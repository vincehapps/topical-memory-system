import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../text_utils.dart';
import '../theme.dart';
import '../widgets.dart';

/// Review session with the four biblez.de style cards.
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({
    super.key,
    this.seriesId,
    this.verseId,
    this.types,
    this.title = 'Review',
    this.practiceAll = false,
  });

  final String? seriesId;
  final String? verseId;
  final Set<CardType>? types;
  final String title;
  final bool practiceAll;

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  late List<StudyCard> _queue;
  int _index = 0;
  bool _revealed = false;
  bool _practiceAll = false;
  final Map<Rating, int> _counts = {for (final r in Rating.values) r: 0};

  @override
  void initState() {
    super.initState();
    _practiceAll = widget.practiceAll;
    _buildQueue();
  }

  void _buildQueue() {
    final due = appState.dueCards(
      seriesId: widget.seriesId,
      verseId: widget.verseId,
      types: widget.types,
    );
    if (due.isEmpty && !_practiceAll) {
      _queue = [];
      return;
    }
    _queue = due.isNotEmpty
        ? due
        : appState.dueCards(
            seriesId: widget.seriesId,
            verseId: widget.verseId,
            types: widget.types,
            includeNotDue: true,
          );
    _queue.shuffle();
    // Keep new cards in a mixed order, but reviews first is fine for study.
    _index = 0;
    _revealed = false;
    for (final r in Rating.values) {
      _counts[r] = 0;
    }
  }

  void _rate(Rating rating) {
    final card = _queue[_index];
    appState.rate(card.verse.id, card.type, rating);
    setState(() {
      _counts[rating] = _counts[rating]! + 1;
      _index++;
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: _queue.isEmpty
          ? _buildEmpty()
          : _index >= _queue.length
              ? _buildSummary()
              : _buildCard(),
    );
  }

  Widget _buildEmpty() {
    final scopeCount = appState
        .dueCards(
          seriesId: widget.seriesId,
          verseId: widget.verseId,
          types: widget.types,
          includeNotDue: true,
        )
        .length;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: TmsColors.tealSoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded,
                  size: 40, color: TmsColors.teal),
            ),
            const SizedBox(height: 18),
            Text('All caught up', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              scopeCount == 0
                  ? 'There are no cards in this deck yet.'
                  : 'No cards are due right now. You can still practice all $scopeCount cards in this deck.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            if (scopeCount > 0)
              FilledButton(
                onPressed: () {
                  setState(() {
                    _practiceAll = true;
                    _buildQueue();
                  });
                },
                child: const Text('Practice all cards'),
              ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary() {
    final total = _queue.length;
    final good = (_counts[Rating.good] ?? 0) + (_counts[Rating.easy] ?? 0);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            const Icon(Icons.auto_stories_rounded,
                size: 44, color: TmsColors.teal),
            const SizedBox(height: 12),
            Text('Session complete',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text('You reviewed $total ${total == 1 ? 'card' : 'cards'}.',
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 18),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                Pill('Again ${_counts[Rating.again]}',
                    background: const Color(0xFFF3DFD8),
                    foreground: TmsColors.clay),
                Pill('Hard ${_counts[Rating.hard]}',
                    background: TmsColors.goldSoft,
                    foreground: const Color(0xFF7A5716)),
                Pill('Good ${_counts[Rating.good]}'),
                Pill('Easy ${_counts[Rating.easy]}',
                    background: const Color(0xFFDCEADF),
                    foreground: TmsColors.green),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              good >= total / 2
                  ? 'Strong work. Come back when the next cards are due.'
                  : 'Keep going. Short daily reviews work best.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard() {
    final study = _queue[_index];
    final verse = study.verse;
    final type = study.type;
    final series = appData.seriesById[verse.series]!;
    final progress = (_index + 1) / _queue.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Column(
            children: [
              Row(
                children: [
                  Pill(type.label, icon: Icons.style_rounded),
                  const Spacer(),
                  Text(
                    '${_index + 1} / ${_queue.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: TmsColors.inkSoft,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 5,
                  backgroundColor: TmsColors.paperDeep,
                  color: TmsColors.gold,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${verse.series} · ${verse.topic}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: TmsColors.inkSoft,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          verse.reference,
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: TmsColors.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          type.hint,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontStyle: FontStyle.italic,
                            color: TmsColors.inkSoft,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _prompt(study, series),
                        if (_revealed) ...[
                          const SizedBox(height: 18),
                          const Divider(),
                          const SizedBox(height: 12),
                          const SectionLabel('ESV'),
                          const SizedBox(height: 8),
                          VerseTextView(verse, fontSize: 21),
                          if (type == CardType.context &&
                              verse.after.isNotEmpty) ...[
                            const SizedBox(height: 14),
                            const SectionLabel('Then comes'),
                            const SizedBox(height: 6),
                            Text(
                              verse.after,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 16,
                                height: 1.5,
                                color: TmsColors.inkSoft,
                              ),
                            ),
                          ],
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: TmsColors.tealSoft,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Interpretation: ${verse.note}',
                              style: const TextStyle(
                                fontSize: 13.5,
                                height: 1.45,
                                color: TmsColors.teal,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        _bottomBar(study),
      ],
    );
  }

  Widget _prompt(StudyCard study, Series series) {
    final verse = study.verse;
    switch (study.type) {
      case CardType.last:
        return Text(
          lastLetters(verse.text),
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 21,
            height: 1.6,
            color: TmsColors.ink,
          ),
        );
      case CardType.first:
        return Text(
          firstLetters(verse.text),
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 22,
            height: 1.6,
            color: TmsColors.ink,
            letterSpacing: 1,
          ),
        );
      case CardType.overview:
        return FirstLettersTable(
          series: series,
          highlightVerseId: verse.id,
        );
      case CardType.context:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (verse.before.isEmpty)
              const Text(
                'This verse opens its chapter.',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontStyle: FontStyle.italic,
                  fontSize: 17,
                  color: TmsColors.inkSoft,
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: TmsColors.paperDeep,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  verse.before,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 17,
                    height: 1.55,
                    color: TmsColors.inkSoft,
                  ),
                ),
              ),
            const SizedBox(height: 12),
            const Text(
              'What is the next verse? Recite it, then what follows.',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 13,
                color: TmsColors.inkSoft,
              ),
            ),
          ],
        );
    }
  }

  Widget _bottomBar(StudyCard study) {
    if (!_revealed) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => setState(() => _revealed = true),
              icon: const Icon(Icons.visibility_rounded, size: 19),
              label: const Text('Show answer'),
            ),
          ),
        ),
      );
    }

    Widget button(Rating rating, String label, Color color, Color fg) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: InkWell(
            onTap: () => _rate(rating),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: fg,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    appState.previewLabel(study.verse, study.type, rating),
                    style: TextStyle(
                      color: fg.withValues(alpha: 0.82),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                button(Rating.again, 'Again', const Color(0xFFF3DFD8),
                    TmsColors.clay),
                button(Rating.hard, 'Hard', TmsColors.goldSoft,
                    const Color(0xFF7A5716)),
                button(Rating.good, 'Good', TmsColors.tealSoft, TmsColors.teal),
                button(Rating.easy, 'Easy', const Color(0xFFDCEADF),
                    TmsColors.green),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Rate how well you remembered the whole verse.',
              style: TextStyle(fontSize: 11.5, color: TmsColors.inkSoft),
            ),
          ],
        ),
      ),
    );
  }
}
