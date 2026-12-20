import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../theme.dart';
import '../widgets.dart';
import 'flashcards_screen.dart';
import 'recite_screen.dart';
import 'series_screen.dart';
import 'tabs.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: const [
          LearnTab(),
          ReviewTab(),
          GamesTab(),
          ScenariosTab(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.local_library_outlined),
            selectedIcon: Icon(Icons.local_library_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.style_outlined),
            selectedIcon: Icon(Icons.style_rounded),
            label: 'Review',
          ),
          NavigationDestination(
            icon: Icon(Icons.extension_outlined),
            selectedIcon: Icon(Icons.extension_rounded),
            label: 'Games',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum_rounded),
            label: 'Scenarios',
          ),
        ],
      ),
    );
  }
}

class LearnTab extends StatelessWidget {
  const LearnTab({super.key});

  void _showAbout(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: TmsColors.surface,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('About this app',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            const Text(
              'The Topical Memory System (TMS) was developed by The Navigators. '
              'It has 60 verses in 5 series, with 6 topics and 2 verses per topic. '
              'Learn verse and reference together, and review every day.',
              style: TextStyle(height: 1.45, color: TmsColors.inkSoft),
            ),
            const SizedBox(height: 14),
            Text(appData.tmsNotice,
                style: const TextStyle(
                    fontSize: 12.5, color: TmsColors.inkSoft, height: 1.4)),
            const SizedBox(height: 10),
            Text(appData.copyright,
                style: const TextStyle(
                    fontSize: 12.5, color: TmsColors.inkSoft, height: 1.4)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Topical Memory System'),
        actions: [
          IconButton(
            onPressed: () => _showAbout(context),
            icon: const Icon(Icons.info_outline_rounded),
            tooltip: 'About',
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final all = appData.allVerses;
          final mastered = appState.masteredCount(all);
          final started = appState.startedCount(all);
          final due = appState.dueCount();
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
            children: [
              _HeroCard(
                mastered: mastered,
                started: started,
                due: due,
                total: all.length,
                onReview: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const FlashcardsScreen(title: 'Review due'),
                  ),
                ),
                onRecite: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ReciteScreen()),
                ),
              ),
              const SizedBox(height: 24),
              const SectionLabel('The five series'),
              const SizedBox(height: 10),
              for (final s in appData.series) ...[
                _SeriesCard(
                  series: s,
                  mastered: appState.masteredCount(s.verses),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SeriesScreen(seriesId: s.id),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 12),
              const Text(
                'The Topical Memory System is a trademark of The Navigators. '
                'Scripture text is the English Standard Version (ESV).',
                style: TextStyle(fontSize: 12, color: TmsColors.inkSoft, height: 1.4),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.mastered,
    required this.started,
    required this.due,
    required this.total,
    required this.onReview,
    required this.onRecite,
  });

  final int mastered;
  final int started;
  final int due;
  final int total;
  final VoidCallback onReview;
  final VoidCallback onRecite;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [TmsColors.secondary, TmsColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hide God\'s word\nin your heart.',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.15,
              color: TmsColors.onPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${appData.allVerses.length} key verses, 30 topics, 5 series. Learn verse and reference together.',
            style: const TextStyle(
              fontSize: 13.5,
              color: TmsColors.onPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(mastered / total * 100).round()}%',
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: TmsColors.onPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text(
                  '$mastered of $total mastered · $started started',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: TmsColors.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: mastered / total,
              minHeight: 7,
              backgroundColor: TmsColors.onPrimary,

              color: TmsColors.teal,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: TmsColors.onPrimary,
                    foregroundColor: TmsColors.teal,
                  ),
                  onPressed: onReview,
                  icon: const Icon(Icons.style_rounded, size: 18),
                  label: Text(due > 0 ? 'Review ($due due)' : 'Review'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: TmsColors.onPrimary,
                    side: const BorderSide(color: TmsColors.onPrimary),
                  ),
                  onPressed: onRecite,
                  icon: const Icon(Icons.record_voice_over_rounded, size: 18),
                  label: const Text('Recite'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SeriesCard extends StatelessWidget {
  const _SeriesCard({
    required this.series,
    required this.mastered,
    required this.onTap,
  });

  final Series series;
  final int mastered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final total = series.verses.length;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: TmsColors.teal,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  series.id,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(series.title,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 3),
                    Text(
                      '$total verses · ${series.topics.length} topics',
                      style: const TextStyle(
                          fontSize: 12.5, color: TmsColors.inkSoft),
                    ),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        Expanded(child: MasteryBar(value: mastered / total)),
                        const SizedBox(width: 8),
                        Text(
                          '$mastered/$total',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: TmsColors.teal,
                          ),
                        ),
                      ],
                    ),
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
