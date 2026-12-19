import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../theme.dart';
import '../widgets.dart';
import 'flashcards_screen.dart';

class VerseScreen extends StatelessWidget {
  const VerseScreen({super.key, required this.verseId});

  final String verseId;

  @override
  Widget build(BuildContext context) {
    final verse = appData.versesById[verseId]!;
    final topic = _topicOf(verse);
    return Scaffold(
      appBar: AppBar(title: Text('${verse.id} · ${verse.reference}')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final mastered = appState.isVerseMastered(verse);
          final started = appState.isVerseStarted(verse);
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 30),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Pill('Series ${verse.series}', icon: Icons.layers_rounded),
                  if (mastered)
                    const Pill('Mastered',
                        icon: Icons.check_circle_rounded,
                        background: Color(0xFFDCEADF),
                        foreground: TmsColors.green)
                  else if (started)
                    const Pill('In progress',
                        background: TmsColors.goldSoft,
                        foreground: Color(0xFF7A5716))
                  else
                    const Pill('Not started',
                        background: TmsColors.paperDeep,
                        foreground: TmsColors.inkSoft),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                verse.reference,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: TmsColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => TopicScreen(
                      seriesId: verse.series,
                      topicTitle: verse.topic,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Topic: ${verse.topic}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: TmsColors.teal,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded,
                          size: 18, color: TmsColors.teal),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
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
                    const SectionLabel('ESV'),
                    const SizedBox(height: 10),
                    VerseTextView(verse, fontSize: 21),
                    const SizedBox(height: 12),
                    if (verse.before.isNotEmpty) ...[
                      const Divider(),
                      const SizedBox(height: 8),
                      const Text(
                        'Before',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                          color: TmsColors.inkSoft,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        verse.before,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 14.5,
                          height: 1.5,
                          color: TmsColors.inkSoft,
                        ),
                      ),
                    ],
                    if (verse.after.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'After',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                          color: TmsColors.inkSoft,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        verse.after,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 14.5,
                          height: 1.5,
                          color: TmsColors.inkSoft,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              StudyPanel(
                title: 'Interpretation',
                icon: Icons.lightbulb_outline_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      verse.note,
                      style: const TextStyle(
                        fontSize: 14.5,
                        height: 1.55,
                        color: TmsColors.ink,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'CONTEXT',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                        color: TmsColors.gold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      topic.context,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.55,
                        color: TmsColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              StudyPanel(
                title: 'How to read it well',
                icon: Icons.fact_check_outlined,
                accent: TmsColors.gold,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final p in topic.points)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 7, right: 8),
                              child: Icon(Icons.circle,
                                  size: 5, color: TmsColors.gold),
                            ),
                            Expanded(
                              child: Text(
                                p,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.5,
                                  color: TmsColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 4),
                    const Text(
                      'USE IT WELL',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                        color: TmsColors.teal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      topic.use,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: TmsColors.inkSoft,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8E9E3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'GUARD AGAINST MISUSE',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.1,
                              color: TmsColors.clay,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            topic.caution,
                            style: const TextStyle(
                              fontSize: 13.5,
                              height: 1.5,
                              color: Color(0xFF6E3626),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => FlashcardsScreen(
                      verseId: verse.id,
                      title: 'Practice ${verse.id}',
                    ),
                  ),
                ),
                icon: const Icon(Icons.style_rounded, size: 19),
                label: const Text('Practice this verse with flashcards'),
              ),
              const SizedBox(height: 10),
              Text(
                'Scripture quotations are from the ESV® Bible (The Holy Bible, English Standard Version®), copyright © 2001 by Crossway.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 11, color: TmsColors.inkSoft, height: 1.4),
              ),
            ],
          );
        },
      ),
    );
  }
}

Topic _topicOf(Verse verse) {
  final series = appData.seriesById[verse.series]!;
  return series.topics.firstWhere((t) => t.title == verse.topic);
}

class TopicScreen extends StatelessWidget {
  const TopicScreen({
    super.key,
    required this.seriesId,
    required this.topicTitle,
  });

  final String seriesId;
  final String topicTitle;

  @override
  Widget build(BuildContext context) {
    final series = appData.seriesById[seriesId]!;
    final topic = series.topics.firstWhere((t) => t.title == topicTitle);
    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 30),
            children: [
              Text(
                'Series ${series.id} · ${series.title}',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: TmsColors.gold,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 4),
              Text(topic.title,
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 8, 4),
                  child: Column(
                    children: [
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
              ),
              const SizedBox(height: 14),
              StudyPanel(
                title: 'Context',
                icon: Icons.map_outlined,
                child: Text(
                  topic.context,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.6,
                    color: TmsColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              StudyPanel(
                title: 'Key points',
                icon: Icons.format_list_bulleted_rounded,
                accent: TmsColors.gold,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final p in topic.points)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 7, right: 8),
                              child: Icon(Icons.circle,
                                  size: 5, color: TmsColors.gold),
                            ),
                            Expanded(
                              child: Text(
                                p,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.5,
                                  color: TmsColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              StudyPanel(
                title: 'Use it well',
                icon: Icons.volunteer_activism_outlined,
                child: Text(
                  topic.use,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.55,
                    color: TmsColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              StudyPanel(
                title: 'Guard against misuse',
                icon: Icons.warning_amber_rounded,
                accent: TmsColors.clay,
                background: const Color(0xFFFBF1ED),
                child: Text(
                  topic.caution,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.55,
                    color: Color(0xFF6E3626),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
