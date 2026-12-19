import 'package:flutter/material.dart';

import 'models.dart';
import 'progress.dart';
import 'text_utils.dart';
import 'theme.dart';

/// ESV verse text in a serif face, with verse numbers for multi-verse passages.
class VerseTextView extends StatelessWidget {
  const VerseTextView(
    this.verse, {
    super.key,
    this.fontSize = 20,
    this.showNumbers = true,
  });

  final Verse verse;
  final double fontSize;
  final bool showNumbers;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: 'serif',
      fontSize: fontSize,
      height: 1.55,
      color: TmsColors.ink,
    );
    if (verse.parts.length == 1 || !showNumbers) {
      return Text(verse.text, style: style);
    }
    return RichText(
      text: TextSpan(
        style: style,
        children: [
          for (final p in verse.parts) ...[
            TextSpan(
              text: '${p.verse} ',
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: TmsColors.gold,
              ),
            ),
            TextSpan(text: '${p.text} '),
          ],
        ],
      ),
    );
  }
}

/// Verse text with blanks, used by the fill-in game and reveal drills.
class VerseBlanksView extends StatelessWidget {
  const VerseBlanksView({
    super.key,
    required this.tokens,
    required this.blanks,
    required this.filled,
    required this.onTapBlank,
    this.fontSize = 20,
  });

  final List<String> tokens;

  /// token index -> blank slot index.
  final Map<int, int> blanks;

  /// blank slot index -> word currently in the slot (null if empty).
  final List<String?> filled;
  final void Function(int slot) onTapBlank;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: 'serif',
      fontSize: fontSize,
      height: 1.7,
      color: TmsColors.ink,
    );
    final spans = <InlineSpan>[];
    for (var i = 0; i < tokens.length; i++) {
      final slot = blanks[i];
      if (slot == null) {
        spans.add(TextSpan(text: '${tokens[i]} ', style: style));
      } else {
        final word = filled[slot];
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: () => onTapBlank(slot),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: word == null
                      ? TmsColors.goldSoft
                      : TmsColors.tealSoft,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(
                    color: word == null ? TmsColors.gold : TmsColors.teal,
                  ),
                ),
                child: Text(
                  word ?? '______',
                  style: style.copyWith(
                    fontSize: fontSize * 0.92,
                    color: word == null ? TmsColors.gold : TmsColors.teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }
    return Text.rich(TextSpan(children: spans));
  }
}

/// Grid of first letters for every verse in a series (biblez.de table card).
class FirstLettersTable extends StatelessWidget {
  const FirstLettersTable({
    super.key,
    required this.series,
    required this.highlightVerseId,
    this.hideHighlight = false,
  });

  final Series series;
  final String highlightVerseId;
  final bool hideHighlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final v in series.verses)
          Builder(builder: (context) {
            final isCurrent = !hideHighlight && v.id == highlightVerseId;
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: isCurrent ? TmsColors.goldSoft : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isCurrent ? TmsColors.gold : TmsColors.line,
                  width: isCurrent ? 1.4 : 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 26,
                    child: Text(
                      v.id,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: isCurrent ? TmsColors.gold : TmsColors.inkSoft,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      firstLetters(v.text),
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 13,
                        height: 1.5,
                        color: isCurrent ? TmsColors.ink : TmsColors.inkSoft,
                        fontWeight:
                            isCurrent ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}

/// A titled card used for teaching sections.
class StudyPanel extends StatelessWidget {
  const StudyPanel({
    super.key,
    required this.title,
    required this.child,
    this.icon,
    this.accent = TmsColors.teal,
    this.background = const Color(0xFFFCF9F1),
  });

  final String title;
  final Widget child;
  final IconData? icon;
  final Color accent;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: TmsColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: accent),
                const SizedBox(width: 6),
              ],
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

/// Shows a short ESV block with its reference.
class VerseSnippet extends StatelessWidget {
  const VerseSnippet(this.verse, {super.key, this.showNote = false});

  final Verse verse;
  final bool showNote;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          verse.reference,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: TmsColors.teal,
          ),
        ),
        const SizedBox(height: 4),
        VerseTextView(verse, fontSize: 16),
        if (showNote) ...[
          const SizedBox(height: 6),
          Text(verse.note, style: Theme.of(context).textTheme.bodySmall),
        ],
      ],
    );
  }
}

/// Small "mastered / started" progress bar for a list of verses.
class MasteryBar extends StatelessWidget {
  const MasteryBar({super.key, required this.value, this.height = 6});

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: TmsColors.paperDeep,
        color: TmsColors.teal,
      ),
    );
  }
}

/// Shows an ESV verse text with its reference and a master status marker.
class VerseRow extends StatelessWidget {
  const VerseRow({super.key, required this.verse, required this.onTap});

  final Verse verse;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final mastered = appState.isVerseMastered(verse);
    final started = appState.isVerseStarted(verse);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: mastered
                    ? TmsColors.teal
                    : started
                        ? TmsColors.goldSoft
                        : TmsColors.paperDeep,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: mastered
                      ? TmsColors.teal
                      : started
                          ? TmsColors.gold
                          : TmsColors.line,
                ),
              ),
              child: mastered
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : Text(
                      verse.id,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: started ? TmsColors.gold : TmsColors.inkSoft,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    verse.reference,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                      color: TmsColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    verse.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 13.5,
                      color: TmsColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, color: TmsColors.inkSoft, size: 20),
          ],
        ),
      ),
    );
  }
}
