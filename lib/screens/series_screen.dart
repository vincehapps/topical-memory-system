import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../theme.dart';
import '../widgets.dart';
import 'verse_screen.dart';

class SeriesScreen extends StatelessWidget {
  const SeriesScreen({super.key, required this.seriesId});

  final String seriesId;

  @override
  Widget build(BuildContext context) {
    final series = appData.seriesById[seriesId]!;
    return Scaffold(
      appBar: AppBar(title: Text('Series $seriesId · ${series.title}')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final mastered = appState.masteredCount(series.verses);
          final started = appState.startedCount(series.verses);
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: TmsColors.tealSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: TmsColors.teal,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            series.id,
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(series.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(color: TmsColors.teal)),
                              const SizedBox(height: 2),
                              Text(
                                '$mastered of ${series.verses.length} mastered · $started started',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: TmsColors.teal,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    MasteryBar(value: mastered / series.verses.length),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              for (var i = 0; i < series.topics.length; i++) ...[
                _TopicCard(series: series, topic: series.topics[i]),
                const SizedBox(height: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({required this.series, required this.topic});

  final Series series;
  final Topic topic;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    topic.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TopicScreen(
                        seriesId: series.id,
                        topicTitle: topic.title,
                      ),
                    ),
                  ),
                  child: const Text('Study'),
                ),
              ],
            ),
            for (final v in topic.verses)
              VerseRow(
                verse: v,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => VerseScreen(verseId: v.id),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
