import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../text_utils.dart';
import '../theme.dart';
import '../widgets.dart';

const int _roundsPerSession = 5;

List<Verse> _versesFor(String? seriesId) =>
    seriesId == null ? appData.allVerses : appState.versesInSeries(seriesId);

List<Verse> _drawSession(String? seriesId, math.Random rng) {
  final pool = [..._versesFor(seriesId)];
  pool.shuffle(rng);
  return pool.take(_roundsPerSession).toList();
}

/// Scope chooser shared by the three games.
class _ScopeSelector extends StatelessWidget {
  const _ScopeSelector({required this.selected, required this.onChanged});

  final String? selected;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: const Text('All 60'),
          selected: selected == null,
          onSelected: (_) => onChanged(null),
        ),
        for (final s in appData.series)
          ChoiceChip(
            label: Text(s.id),
            selected: selected == s.id,
            onSelected: (_) => onChanged(s.id),
          ),
      ],
    );
  }
}

class _ScoreHeader extends StatelessWidget {
  const _ScoreHeader({
    required this.round,
    required this.score,
    required this.done,
  });

  final int round;
  final int score;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          done ? 'Session complete' : 'Verse ${round + 1} of $_roundsPerSession',
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: TmsColors.inkSoft,
          ),
        ),
        const Spacer(),
        Pill('Score $score', icon: Icons.star_rounded),
      ],
    );
  }
}

class _ResultBanner extends StatelessWidget {
  const _ResultBanner({required this.correct, required this.text});

  final bool correct;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: correct ? const Color(0xFFDCEADF) : const Color(0xFFF3DFD8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            correct ? Icons.check_circle_rounded : Icons.info_rounded,
            color: correct ? TmsColors.green : TmsColors.clay,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.45,
                fontWeight: FontWeight.w600,
                color: correct ? TmsColors.green : TmsColors.clay,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionDone extends StatelessWidget {
  const _SessionDone({
    required this.score,
    required this.best,
    required this.onAgain,
  });

  final int score;
  final int best;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        const Icon(Icons.emoji_events_rounded, size: 48, color: TmsColors.gold),
        const SizedBox(height: 12),
        Text('You scored $score / $_roundsPerSession',
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text('Best score: $best',
            style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: onAgain,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Play again'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Back to games'),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Game 1: Word order
// ---------------------------------------------------------------------------

class WordOrderGameScreen extends StatefulWidget {
  const WordOrderGameScreen({super.key});

  @override
  State<WordOrderGameScreen> createState() => _WordOrderGameScreenState();
}

class _Tile {
  _Tile(this.id, this.word);
  final int id;
  final String word;
}

class _WordOrderGameScreenState extends State<WordOrderGameScreen> {
  final math.Random _rng = math.Random();
  String? _seriesId;
  List<Verse> _session = [];
  int _round = 0;
  int _score = 0;
  bool _done = false;
  bool? _result;

  List<String> _target = [];
  List<_Tile> _pool = [];
  List<_Tile> _placed = [];

  @override
  void initState() {
    super.initState();
    _startSession();
  }

  void _startSession() {
    _session = _drawSession(_seriesId, _rng);
    _round = 0;
    _score = 0;
    _done = false;
    _setupRound();
  }

  void _setupRound() {
    final verse = _session[_round];
    _target = wordsOf(verse.text);
    final tiles = [
      for (var i = 0; i < _target.length; i++) _Tile(i, _target[i]),
    ];
    _pool = [...tiles]..shuffle(_rng);
    _placed = [];
    _result = null;
  }

  void _place(_Tile tile) {
    if (_result != null) return;
    setState(() {
      _pool.remove(tile);
      _placed.add(tile);
    });
  }

  void _unplace(_Tile tile) {
    if (_result != null) return;
    setState(() {
      _placed.remove(tile);
      _pool.add(tile);
    });
  }

  void _undo() {
    if (_result != null || _placed.isEmpty) return;
    setState(() => _pool.add(_placed.removeLast()));
  }

  void _clear() {
    if (_result != null) return;
    setState(() {
      _pool.addAll(_placed);
      _placed = [];
    });
  }

  void _check() {
    final ok = wordsEqual(_placed.map((t) => t.word).toList(), _target);
    setState(() {
      _result = ok;
      if (ok) _score++;
    });
  }

  void _next() {
    if (_round + 1 >= _session.length) {
      appState.recordScore('word_order', _score);
      setState(() => _done = true);
    } else {
      setState(() {
        _round++;
        _setupRound();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final verse = _session.isEmpty ? null : _session[_round];
    return Scaffold(
      appBar: AppBar(title: const Text('Word order')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
        children: [
          _ScopeSelector(
            selected: _seriesId,
            onChanged: (value) {
              setState(() {
                _seriesId = value;
                _startSession();
              });
            },
          ),
          const SizedBox(height: 12),
          if (_done)
            _SessionDone(
              score: _score,
              best: appState.bestScore('word_order'),
              onAgain: () => setState(_startSession),
            )
          else if (verse != null) ...[
            _ScoreHeader(round: _round, score: _score, done: false),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      verse.reference,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: TmsColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${verse.series} · ${verse.topic}',
                      style: const TextStyle(
                          fontSize: 12, color: TmsColors.inkSoft),
                    ),
                    const SizedBox(height: 12),
                    const SectionLabel('Your verse'),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 74),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: TmsColors.paperDeep,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: _placed.isEmpty
                          ? const Text(
                              'Tap the words below in the right order.',
                              style: TextStyle(
                                  fontSize: 13,
                                  fontStyle: FontStyle.italic,
                                  color: TmsColors.inkSoft),
                            )
                          : Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final t in _placed)
                                  _WordChip(
                                    word: t.word,
                                    selected: true,
                                    onTap: () => _unplace(t),
                                  ),
                              ],
                            ),
                    ),
                    const SizedBox(height: 12),
                    const SectionLabel('Word bank'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final t in _pool)
                          _WordChip(
                            word: t.word,
                            onTap: () => _place(t),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_result != null) ...[
              _ResultBanner(
                correct: _result!,
                text: _result!
                    ? 'Correct. ${verse.reference} in the right order.'
                    : 'Not yet. Read the ESV text below, then try the next one.',
              ),
              if (_result == false) ...[
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionLabel('ESV'),
                        const SizedBox(height: 6),
                        VerseTextView(verse, fontSize: 17),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _next,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(_round + 1 >= _session.length
                      ? 'See score'
                      : 'Next verse'),
                ),
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _undo,
                      child: const Text('Undo'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clear,
                      child: const Text('Clear'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _pool.isEmpty && _placed.isNotEmpty ? _check : null,
                  child: const Text('Check order'),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _WordChip extends StatelessWidget {
  const _WordChip({
    required this.word,
    required this.onTap,
    this.selected = false,
  });

  final String word;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? TmsColors.tealSoft : const Color(0xFFFCF9F1),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: selected ? TmsColors.teal : TmsColors.line,
          ),
        ),
        child: Text(
          word,
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 16,
            color: selected ? TmsColors.teal : TmsColors.ink,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Game 2: Fill the blank
// ---------------------------------------------------------------------------

class FillBlankGameScreen extends StatefulWidget {
  const FillBlankGameScreen({super.key});

  @override
  State<FillBlankGameScreen> createState() => _FillBlankGameScreenState();
}

class _FillBlankGameScreenState extends State<FillBlankGameScreen> {
  String? _seriesId;
  List<Verse> _session = [];
  int _round = 0;
  int _score = 0;
  bool _done = false;
  bool? _result;

  List<String> _tokens = [];
  Map<int, int> _blanks = {};
  List<String> _missing = [];
  List<String?> _filled = [];
  List<String> _bank = [];

  @override
  void initState() {
    super.initState();
    _startSession();
  }

  void _startSession() {
    _session = _drawSession(_seriesId, math.Random());
    _round = 0;
    _score = 0;
    _done = false;
    _setupRound();
  }

  void _setupRound() {
    final verse = _session[_round];
    _tokens = wordsOf(verse.text);
    final wordIndexes = <int>[
      for (var i = 0; i < _tokens.length; i++)
        if (RegExp(r'[A-Za-z]').hasMatch(_tokens[i])) i,
    ];
    final rng = math.Random(verse.id.hashCode ^ 77);
    final candidates = [...wordIndexes]..shuffle(rng);
    final count = math.min(4, math.max(2, _tokens.length ~/ 7));
    final chosen = candidates.take(count).toList()..sort();
    _blanks = {
      for (var slot = 0; slot < chosen.length; slot++) chosen[slot]: slot,
    };
    _missing = [for (final i in chosen) _tokens[i]];
    _filled = List<String?>.filled(chosen.length, null);
    _bank = [..._missing]..shuffle(rng);
    _result = null;
  }

  void _tapBlank(int slot) {
    if (_result != null) return;
    if (_filled[slot] != null) {
      setState(() {
        _bank.add(_filled[slot]!);
        _filled[slot] = null;
      });
    }
  }

  void _tapBank(String word) {
    if (_result != null) return;
    final slot = _filled.indexWhere((w) => w == null);
    if (slot == -1) return;
    setState(() {
      _filled[slot] = word;
      _bank.remove(word);
    });
  }

  void _clear() {
    if (_result != null) return;
    setState(() {
      _bank = [..._missing]..shuffle(math.Random(_round + 5));
      _filled = List<String?>.filled(_missing.length, null);
    });
  }

  bool get _complete => !_filled.contains(null);

  void _check() {
    var ok = true;
    for (var i = 0; i < _missing.length; i++) {
      if (_normWord(_filled[i] ?? '') != _normWord(_missing[i])) {
        ok = false;
      }
    }
    setState(() {
      _result = ok;
      if (ok) _score++;
    });
  }

  void _next() {
    if (_round + 1 >= _session.length) {
      appState.recordScore('fill_blank', _score);
      setState(() => _done = true);
    } else {
      setState(() {
        _round++;
        _setupRound();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final verse = _session.isEmpty ? null : _session[_round];
    return Scaffold(
      appBar: AppBar(title: const Text('Fill the blank')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
        children: [
          _ScopeSelector(
            selected: _seriesId,
            onChanged: (value) {
              setState(() {
                _seriesId = value;
                _startSession();
              });
            },
          ),
          const SizedBox(height: 12),
          if (_done)
            _SessionDone(
              score: _score,
              best: appState.bestScore('fill_blank'),
              onAgain: () => setState(_startSession),
            )
          else if (verse != null) ...[
            _ScoreHeader(round: _round, score: _score, done: false),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      verse.reference,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: TmsColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${verse.series} · ${verse.topic}',
                      style: const TextStyle(
                          fontSize: 12, color: TmsColors.inkSoft),
                    ),
                    const SizedBox(height: 14),
                    VerseBlanksView(
                      tokens: _tokens,
                      blanks: _blanks,
                      filled: _filled,
                      onTapBlank: _tapBlank,
                      fontSize: 19,
                    ),
                    const SizedBox(height: 16),
                    const SectionLabel('Word bank'),
                    const SizedBox(height: 8),
                    if (_bank.isEmpty)
                      const Text(
                        'All words placed. Tap a word in the verse to remove it.',
                        style: TextStyle(
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            color: TmsColors.inkSoft),
                      )
                    else
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final w in _bank)
                            InkWell(
                              onTap: () => _tapBank(w),
                              borderRadius: BorderRadius.circular(9),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: TmsColors.goldSoft,
                                  borderRadius: BorderRadius.circular(9),
                                  border:
                                      Border.all(color: TmsColors.gold),
                                ),
                                child: Text(
                                  w,
                                  style: const TextStyle(
                                    fontFamily: 'serif',
                                    fontSize: 16,
                                    color: Color(0xFF6B4A12),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_result != null) ...[
              _ResultBanner(
                correct: _result!,
                text: _result!
                    ? 'Correct. You filled ${verse.reference} well.'
                    : 'Not quite. Read the whole verse below, then try the next one.',
              ),
              if (_result == false) ...[
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionLabel('ESV'),
                        const SizedBox(height: 6),
                        VerseTextView(verse, fontSize: 17),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _next,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(_round + 1 >= _session.length
                      ? 'See score'
                      : 'Next verse'),
                ),
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clear,
                      child: const Text('Clear'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      onPressed: _complete ? _check : null,
                      child: const Text('Check answers'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ],
      ),
    );
  }
}

String _normWord(String w) => w
    .toLowerCase()
    .replaceAll('’', "'")
    .replaceAll(RegExp(r'[^a-z0-9]'), '');

// ---------------------------------------------------------------------------
// Game 3: Reference match
// ---------------------------------------------------------------------------

class _RefQuestion {
  _RefQuestion({
    required this.verse,
    required this.options,
  });

  final Verse verse;
  final List<String> options;
}

class ReferenceMatchGameScreen extends StatefulWidget {
  const ReferenceMatchGameScreen({super.key});

  @override
  State<ReferenceMatchGameScreen> createState() =>
      _ReferenceMatchGameScreenState();
}

class _ReferenceMatchGameScreenState extends State<ReferenceMatchGameScreen> {
  final math.Random _rng = math.Random();
  String? _seriesId;
  List<_RefQuestion> _questions = [];
  int _round = 0;
  int _score = 0;
  bool _done = false;
  String? _picked;

  @override
  void initState() {
    super.initState();
    _startSession();
  }

  void _startSession() {
    final session = _drawSession(_seriesId, _rng);
    final distractors = appData.allVerses;
    _questions = [];
    for (final v in session) {
      final refs = <String>{v.reference};
      while (refs.length < 4) {
        refs.add(distractors[_rng.nextInt(distractors.length)].reference);
      }
      final options = refs.toList()..shuffle(_rng);
      _questions.add(_RefQuestion(verse: v, options: options));
    }
    _round = 0;
    _score = 0;
    _done = false;
    _picked = null;
  }

  void _pick(String reference) {
    if (_picked != null) return;
    final q = _questions[_round];
    setState(() {
      _picked = reference;
      if (reference == q.verse.reference) _score++;
    });
  }

  void _next() {
    if (_round + 1 >= _questions.length) {
      appState.recordScore('reference_match', _score);
      setState(() => _done = true);
    } else {
      setState(() {
        _round++;
        _picked = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final active = !_done && _questions.isNotEmpty;
    final q = active ? _questions[_round] : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Reference match')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
        children: [
          _ScopeSelector(
            selected: _seriesId,
            onChanged: (value) {
              setState(() {
                _seriesId = value;
                _startSession();
              });
            },
          ),
          const SizedBox(height: 12),
          if (_done)
            _SessionDone(
              score: _score,
              best: appState.bestScore('reference_match'),
              onAgain: () => setState(_startSession),
            )
          else if (q != null) ...[
            _ScoreHeader(round: _round, score: _score, done: false),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionLabel('Which reference is this?'),
                    const SizedBox(height: 10),
                    VerseTextView(q.verse, fontSize: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            for (final opt in q.options)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _RefOption(
                  reference: opt,
                  state: _picked == null
                      ? _OptState.idle
                      : opt == q.verse.reference
                          ? _OptState.correct
                          : opt == _picked
                              ? _OptState.wrong
                              : _OptState.idle,
                  onTap: () => _pick(opt),
                ),
              ),
            if (_picked != null) ...[
              const SizedBox(height: 4),
              _ResultBanner(
                correct: _picked == q.verse.reference,
                text: _picked == q.verse.reference
                    ? 'Correct. ${q.verse.id} is ${q.verse.reference}.'
                    : 'That is $_picked. This verse is ${q.verse.id} ${q.verse.reference}.',
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _next,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(_round + 1 >= _questions.length
                      ? 'See score'
                      : 'Next verse'),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

enum _OptState { idle, correct, wrong }

class _RefOption extends StatelessWidget {
  const _RefOption({
    required this.reference,
    required this.state,
    required this.onTap,
  });

  final String reference;
  final _OptState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color border = TmsColors.line;
    Color bg = const Color(0xFFFCF9F1);
    Color fg = TmsColors.ink;
    IconData? icon;
    if (state == _OptState.correct) {
      border = TmsColors.green;
      bg = const Color(0xFFDCEADF);
      fg = TmsColors.green;
      icon = Icons.check_circle_rounded;
    } else if (state == _OptState.wrong) {
      border = TmsColors.clay;
      bg = const Color(0xFFF3DFD8);
      fg = TmsColors.clay;
      icon = Icons.cancel_rounded;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                reference,
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ),
            if (icon != null) Icon(icon, color: fg, size: 20),
          ],
        ),
      ),
    );
  }
}
