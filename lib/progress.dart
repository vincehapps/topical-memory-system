import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data.dart';
import 'models.dart';

/// The four biblez.de style card types.
enum CardType { last, first, overview, context }

extension CardTypeX on CardType {
  String get key => name;

  String get label => switch (this) {
        CardType.last => 'Last letters',
        CardType.first => 'First letters',
        CardType.overview => 'Overview table',
        CardType.context => 'In context',
      };

  String get hint => switch (this) {
        CardType.last => 'Every word shows all but its last letter.',
        CardType.first => 'Every word shows only its first letter.',
        CardType.overview =>
          'First letters of every verse in the series. Your verse is marked.',
        CardType.context =>
          'The verse before is shown. Recite this verse, then what follows.',
      };

  String get shortLabel => switch (this) {
        CardType.last => 'Last letters',
        CardType.first => 'First letters',
        CardType.overview => 'Overview',
        CardType.context => 'Context',
      };
}

enum Rating { again, hard, good, easy }

class CardState {
  CardState({
    required this.reps,
    required this.ease,
    required this.intervalDays,
    required this.dueMs,
  });

  int reps;
  double ease;
  int intervalDays;
  int dueMs;

  bool get isNew => reps == 0;

  Map<String, dynamic> toJson() => {
        'r': reps,
        'e': ease,
        'i': intervalDays,
        'd': dueMs,
      };

  factory CardState.fromJson(Map<String, dynamic> j) => CardState(
        reps: j['r'] as int,
        ease: (j['e'] as num).toDouble(),
        intervalDays: j['i'] as int,
        dueMs: j['d'] as int,
      );
}

class StudyCard {
  StudyCard({required this.verse, required this.type, required this.state});

  final Verse verse;
  final CardType type;

  /// Null for a card that has never been reviewed.
  final CardState? state;

  String get key => cardKey(verse.id, type);

  bool get isNew => state == null;
}

String cardKey(String verseId, CardType type) => '$verseId|${type.key}';

class AppState extends ChangeNotifier {
  static const _prefsKey = 'tms_progress_v1';

  final Map<String, CardState> _cards = {};
  final Set<String> _completedScenarios = {};
  final Map<String, int> _bestScores = {};
  SharedPreferences? _prefs;

  Future<void> load() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      final raw = _prefs?.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        final cards = map['cards'] as Map<String, dynamic>? ?? {};
        for (final entry in cards.entries) {
          _cards[entry.key] =
              CardState.fromJson(entry.value as Map<String, dynamic>);
        }
        _completedScenarios
            .addAll((map['scenarios'] as List? ?? []).cast<String>());
        final scores = map['scores'] as Map<String, dynamic>? ?? {};
        for (final e in scores.entries) {
          _bestScores[e.key] = e.value as int;
        }
      }
    } catch (_) {
      // Fresh start if stored data cannot be read.
    }
    notifyListeners();
  }

  void _persist() {
    final payload = jsonEncode({
      'cards': {for (final e in _cards.entries) e.key: e.value.toJson()},
      'scenarios': _completedScenarios.toList(),
      'scores': _bestScores,
    });
    unawaited(_prefs?.setString(_prefsKey, payload));
  }

  // ---------- Card access ----------

  CardState? cardFor(String verseId, CardType type) =>
      _cards[cardKey(verseId, type)];

  bool isDue(String verseId, CardType type, [DateTime? now]) {
    final c = _cards[cardKey(verseId, type)];
    if (c == null) return true;
    final t = (now ?? DateTime.now()).millisecondsSinceEpoch;
    return c.dueMs <= t;
  }

  CardState _nextState(CardState? old, Rating rating, DateTime now) {
    final base = old ??
        CardState(reps: 0, ease: 2.5, intervalDays: 0, dueMs: 0);
    var ease = base.ease;
    int interval;
    Duration delay;
    switch (rating) {
      case Rating.again:
        ease = math.max(1.3, ease - 0.2);
        interval = 0;
        delay = const Duration(minutes: 10);
        break;
      case Rating.hard:
        ease = math.max(1.3, ease - 0.15);
        interval =
            base.intervalDays == 0 ? 1 : math.max(1, (base.intervalDays * 1.2).round());
        delay = Duration(days: interval);
        break;
      case Rating.good:
        interval = base.intervalDays == 0
            ? 1
            : math.max(1, (base.intervalDays * ease).round());
        delay = Duration(days: interval);
        break;
      case Rating.easy:
        ease = ease + 0.15;
        interval = base.intervalDays == 0
            ? 4
            : math.max(2, (base.intervalDays * ease * 1.3).round() + 1);
        delay = Duration(days: interval);
        break;
    }
    return CardState(
      reps: base.reps + 1,
      ease: ease,
      intervalDays: interval,
      dueMs: now.add(delay).millisecondsSinceEpoch,
    );
  }

  /// Apply a rating and store the result. Returns the new card state.
  CardState rate(String verseId, CardType type, Rating rating) {
    final key = cardKey(verseId, type);
    final next = _nextState(_cards[key], rating, DateTime.now());
    _cards[key] = next;
    _persist();
    notifyListeners();
    return next;
  }

  /// What the rating will schedule, for button labels.
  String previewLabel(Verse verse, CardType type, Rating rating) {
    final next = _nextState(cardFor(verse.id, type), rating, DateTime.now());
    if (rating == Rating.again) return '10 min';
    final d = next.intervalDays;
    return d == 1 ? '1 day' : '$d days';
  }

  // ---------- Scopes and due lists ----------

  List<Verse> versesInSeries(String seriesId) =>
      appData.seriesById[seriesId]?.verses ?? const [];

  List<Verse> versesInSeriesAndTopic(String seriesId, String topicTitle) {
    final s = appData.seriesById[seriesId];
    if (s == null) return const [];
    for (final t in s.topics) {
      if (t.title == topicTitle) return t.verses;
    }
    return const [];
  }

  /// Cards due for a scope. [seriesId] null means all 60 verses.
  /// [verseId] limits to one verse. [types] limits the card types.
  List<StudyCard> dueCards({
    String? seriesId,
    String? verseId,
    Set<CardType>? types,
    bool includeNotDue = false,
  }) {
    final now = DateTime.now();
    final verses = verseId != null
        ? [appData.versesById[verseId]!]
        : seriesId != null
            ? versesInSeries(seriesId)
            : appData.allVerses;
    final allowed = types ??
        (verseId != null
            ? {CardType.last, CardType.first, CardType.context}
            : CardType.values.toSet());
    final out = <StudyCard>[];
    for (final v in verses) {
      for (final type in CardType.values) {
        if (!allowed.contains(type)) continue;
        final state = _cards[cardKey(v.id, type)];
        final due = state == null ||
            state.dueMs <= now.millisecondsSinceEpoch;
        if (due || includeNotDue) {
          out.add(StudyCard(verse: v, type: type, state: state));
        }
      }
    }
    // Due reviews first (oldest due first), then new cards in TMS order.
    out.sort((a, b) {
      final ad = a.state?.dueMs ?? 1 << 60;
      final bd = b.state?.dueMs ?? 1 << 60;
      if (a.isNew != b.isNew) return a.isNew ? 1 : -1;
      return ad.compareTo(bd);
    });
    return out;
  }

  int dueCount({String? seriesId}) =>
      dueCards(seriesId: seriesId).length;

  // ---------- Verse mastery ----------

  bool isVerseStarted(Verse v) =>
      cardFor(v.id, CardType.last) != null ||
      cardFor(v.id, CardType.first) != null;

  bool isVerseMastered(Verse v) {
    final a = cardFor(v.id, CardType.last);
    final b = cardFor(v.id, CardType.first);
    return a != null &&
        b != null &&
        a.intervalDays >= 14 &&
        b.intervalDays >= 14;
  }

  int masteredCount(List<Verse> verses) =>
      verses.where(isVerseMastered).length;

  int startedCount(List<Verse> verses) =>
      verses.where(isVerseStarted).length;

  // ---------- Scenarios and games ----------

  bool isScenarioComplete(String id) => _completedScenarios.contains(id);

  void completeScenario(String id) {
    if (_completedScenarios.add(id)) {
      _persist();
      notifyListeners();
    }
  }

  int bestScore(String game) => _bestScores[game] ?? 0;

  void recordScore(String game, int score) {
    if (score > bestScore(game)) {
      _bestScores[game] = score;
      _persist();
      notifyListeners();
    }
  }
}

final AppState appState = AppState();
