import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../theme.dart';
import 'flashcards_screen.dart';
import 'game_screens.dart';
import 'recite_screen.dart';
import 'scenarios_screen.dart';

class ReviewTab extends StatefulWidget {
  const ReviewTab({super.key});

  @override
  State<ReviewTab> createState() => _ReviewTabState();
}

class _ReviewTabState extends State<ReviewTab> {
  String? _seriesId;
  CardType? _type;

  Set<CardType>? get _types =>
      _type == null ? null : {_type!};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final due = appState.dueCards(seriesId: _seriesId, types: _types);
          final all = appState.dueCards(
              seriesId: _seriesId, types: _types, includeNotDue: true);
          final newCount = due.where((c) => c.isNew).length;
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            children: [
              Text(
                'Spaced review in the biblez.de card style',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Each verse makes four cards: last letters, first letters, an overview table, and a context card. Rate how well you recalled it, and the card comes back later.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              const SectionLabel('Deck'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('All 60'),
                    selected: _seriesId == null,
                    onSelected: (_) => setState(() => _seriesId = null),
                  ),
                  for (final s in appData.series)
                    ChoiceChip(
                      label: Text('${s.id} · ${s.title}'),
                      selected: _seriesId == s.id,
                      onSelected: (_) => setState(() => _seriesId = s.id),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              const SectionLabel('Card type'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('All types'),
                    selected: _type == null,
                    onSelected: (_) => setState(() => _type = null),
                  ),
                  for (final t in CardType.values)
                    ChoiceChip(
                      label: Text(t.shortLabel),
                      selected: _type == t,
                      onSelected: (_) => setState(() => _type = t),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCF9F1),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: TmsColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                due.isEmpty
                                    ? 'All caught up'
                                    : '${due.length} ${due.length == 1 ? 'card' : 'cards'} due',
                                style:
                                    Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${all.length} cards in this deck · $newCount new',
                                style: const TextStyle(
                                    fontSize: 12.5,
                                    color: TmsColors.inkSoft),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 52,
                          height: 52,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: TmsColors.tealSoft,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${due.length}',
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: TmsColors.teal,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: all.isEmpty
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => FlashcardsScreen(
                                      seriesId: _seriesId,
                                      types: _types,
                                      title: _seriesId == null
                                          ? 'Review'
                                          : 'Review · Series $_seriesId',
                                      practiceAll: due.isEmpty,
                                    ),
                                  ),
                                );
                              },
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(due.isEmpty
                            ? 'Practice all cards'
                            : 'Start review'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionLabel('Recite a passage'),
              const SizedBox(height: 6),
              Text(
                'Open a verse one step at a time: reference only, then first letters, then last letters, then the full ESV text. This is the biblez.de "Recite" way to test a whole passage.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ReciteScreen()),
                  ),
                  icon: const Icon(Icons.record_voice_over_rounded, size: 19),
                  label: const Text('Open recite mode'),
                ),
              ),
              const SizedBox(height: 22),
              const SectionLabel('How the cards work'),
              const SizedBox(height: 8),
              for (final t in CardType.values) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.style_rounded,
                          size: 16, color: TmsColors.gold),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${t.label}. ',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: TmsColors.ink,
                                  fontSize: 13.5,
                                ),
                              ),
                              TextSpan(
                                text: t.hint,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: TmsColors.inkSoft,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class GamesTab extends StatelessWidget {
  const GamesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini games')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            children: [
              const Text(
                'Learn the words, the order, and the references. Each game pulls verses from all 60 or from one series.',
                style: TextStyle(color: TmsColors.inkSoft, height: 1.4),
              ),
              const SizedBox(height: 16),
              _GameCard(
                title: 'Word order',
                description:
                    'Words of a verse are shuffled. Tap them in the right order to rebuild the ESV text.',
                icon: Icons.sort_rounded,
                color: TmsColors.teal,
                best: appState.bestScore('word_order'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const WordOrderGameScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _GameCard(
                title: 'Fill the blank',
                description:
                    'Some words are missing from the verse. Pick the right words from the word bank to fill each gap.',
                icon: Icons.edit_note_rounded,
                color: TmsColors.gold,
                best: appState.bestScore('fill_blank'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const FillBlankGameScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _GameCard(
                title: 'Reference match',
                description:
                    'Read the verse and pick its reference. Trains you to know the address of each TMS verse.',
                icon: Icons.menu_book_rounded,
                color: TmsColors.clay,
                best: appState.bestScore('reference_match'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const ReferenceMatchGameScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Flashcards also count as practice: open Review for first-letter and overview drills.',
                style: TextStyle(fontSize: 12.5, color: TmsColors.inkSoft),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  const _GameCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.best,
    required this.onTap,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final int best;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(title,
                              style: Theme.of(context).textTheme.titleMedium),
                        ),
                        if (best > 0)
                          Pill('Best $best',
                              background: TmsColors.goldSoft,
                              foreground: const Color(0xFF7A5716)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(description,
                        style: const TextStyle(
                            fontSize: 13,
                            color: TmsColors.inkSoft,
                            height: 1.4)),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right_rounded, color: TmsColors.inkSoft),
            ],
          ),
        ),
      ),
    );
  }
}

class ScenariosTab extends StatelessWidget {
  const ScenariosTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scenario walkthroughs')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final done = appData.scenarios
              .where((s) => appState.isScenarioComplete(s.id))
              .length;
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            children: [
              Text(
                'Real situations, real choices. In each step, pick the verse that best fits the need. Then read why it fits better than the other good verses.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '$done of ${appData.scenarios.length} walkthroughs complete',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: TmsColors.teal,
                ),
              ),
              const SizedBox(height: 14),
              for (final s in appData.scenarios) ...[
                _ScenarioCard(scenario: s),
                const SizedBox(height: 10),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({required this.scenario});

  final Scenario scenario;

  @override
  Widget build(BuildContext context) {
    final done = appState.isScenarioComplete(scenario.id);
    return Card(
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ScenarioPlayScreen(scenarioId: scenario.id),
          ),
        ),
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(scenario.title,
                        style: Theme.of(context).textTheme.titleMedium),
                  ),
                  if (done)
                    const Pill('Complete', icon: Icons.check_rounded)
                  else
                    Pill('${scenario.steps.length} steps',
                        background: TmsColors.paperDeep,
                        foreground: TmsColors.inkSoft),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                scenario.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 13, color: TmsColors.inkSoft, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
