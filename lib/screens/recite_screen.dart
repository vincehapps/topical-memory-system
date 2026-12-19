import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../text_utils.dart';
import '../theme.dart';

/// Recite mode, like the biblez.de "Recite" feature:
/// each verse opens in steps: reference only -> first letters -> last letters -> full text.
class ReciteScreen extends StatefulWidget {
  const ReciteScreen({super.key, this.initialSeriesId});

  final String? initialSeriesId;

  @override
  State<ReciteScreen> createState() => _ReciteScreenState();
}

class _ReciteScreenState extends State<ReciteScreen> {
  late String _seriesId;
  final Map<String, int> _levels = {};

  static const _stageNames = [
    'Reference only',
    'First letters',
    'Last letters',
    'Full text',
  ];

  @override
  void initState() {
    super.initState();
    _seriesId = widget.initialSeriesId ?? appData.series.first.id;
  }

  int _level(String verseId) => _levels[verseId] ?? 0;

  void _setLevel(String verseId, int value) {
    setState(() {
      _levels[verseId] = value.clamp(0, 3);
    });
  }

  void _stepAll(int delta) {
    final verses = appData.seriesById[_seriesId]!.verses;
    setState(() {
      for (final v in verses) {
        _levels[v.id] = (_level(v.id) + delta).clamp(0, 3);
      }
    });
  }

  void _setAll(int value) {
    final verses = appData.seriesById[_seriesId]!.verses;
    setState(() {
      for (final v in verses) {
        _levels[v.id] = value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final series = appData.seriesById[_seriesId]!;
    return Scaffold(
      appBar: AppBar(title: const Text('Recite')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Open each verse one step at a time. Tap a verse to show more.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: _seriesId,
                  decoration: InputDecoration(
                    labelText: 'Passage',
                    filled: true,
                    fillColor: const Color(0xFFFCF9F1),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: TmsColors.line),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: TmsColors.line),
                    ),
                  ),
                  items: [
                    for (final s in appData.series)
                      DropdownMenuItem(
                        value: s.id,
                        child: Text('${s.id} · ${s.title}'),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _seriesId = value);
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 16),
              children: [
                for (final topic in series.topics) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 6),
                    child: Row(
                      children: [
                        Text(
                          topic.title.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                            color: TmsColors.gold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(child: Divider()),
                      ],
                    ),
                  ),
                  for (final v in topic.verses)
                    _ReciteTile(
                      verse: v,
                      level: _level(v.id),
                      stageName: _stageNames[_level(v.id)],
                      onTap: () => _setLevel(v.id, _level(v.id) + 1),
                      onReset: () => _setLevel(v.id, 0),
                    ),
                ],
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _stepAll(1),
                          child: const Text('Reveal next'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _setAll(3),
                          child: const Text('Show all'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _setAll(0),
                          child: const Text('Reset'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReciteTile extends StatelessWidget {
  const _ReciteTile({
    required this.verse,
    required this.level,
    required this.stageName,
    required this.onTap,
    required this.onReset,
  });

  final Verse verse;
  final int level;
  final String stageName;
  final VoidCallback onTap;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (level) {
      case 0:
        body = const Text(
          'Tap to see the first letters.',
          style: TextStyle(
            fontSize: 13,
            fontStyle: FontStyle.italic,
            color: TmsColors.inkSoft,
          ),
        );
        break;
      case 1:
        body = Text(
          firstLetters(verse.text),
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 17,
            height: 1.55,
            color: TmsColors.ink,
            letterSpacing: 0.8,
          ),
        );
        break;
      case 2:
        body = Text(
          lastLetters(verse.text),
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 17,
            height: 1.55,
            color: TmsColors.ink,
          ),
        );
        break;
      default:
        body = Text(
          verse.text,
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 17,
            height: 1.55,
            color: TmsColors.ink,
          ),
        );
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        onLongPress: onReset,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    verse.id,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: TmsColors.gold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      verse.reference,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: TmsColors.ink,
                      ),
                    ),
                  ),
                  Pill(
                    stageName,
                    background: level == 3
                        ? const Color(0xFFDCEADF)
                        : TmsColors.paperDeep,
                    foreground: level == 3
                        ? TmsColors.green
                        : TmsColors.inkSoft,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              body,
            ],
          ),
        ),
      ),
    );
  }
}
