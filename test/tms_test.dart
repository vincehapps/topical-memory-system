import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:topical_memory_system/text_utils.dart';

void main() {
  test('firstLetters keeps punctuation and spacing', () {
    expect(firstLetters('For God so loved the world,'), 'F G s l t w,');
  });

  test('lastLetters hides the last letter of each word', () {
    expect(lastLetters('For God so loved'), 'Fo_ Go_ s_ love_');
  });

  test('wordsEqual ignores case and punctuation', () {
    expect(wordsEqual(['For', 'God,'], ['for', 'god']), isTrue);
    expect(wordsEqual(['For', 'God'], ['God', 'For']), isFalse);
  });

  test('asset has all 60 verses, 30 topics, and valid scenarios', () {
    final raw = File('assets/data/tms.json').readAsStringSync();
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final series = data['series'] as List;
    expect(series.length, 5);
    final verses = <String, Map<String, dynamic>>{};
    var topicCount = 0;
    for (final s in series) {
      final topics = (s as Map<String, dynamic>)['topics'] as List;
      topicCount += topics.length;
      for (final t in topics) {
        final topic = t as Map<String, dynamic>;
        expect(topic['verses'], hasLength(2));
        for (final v in topic['verses'] as List) {
          final verse = v as Map<String, dynamic>;
          expect((verse['text'] as String).trim(), isNotEmpty);
          expect((verse['note'] as String).trim(), isNotEmpty);
          verses[verse['id'] as String] = verse;
        }
      }
    }
    expect(verses.length, 60);
    expect(topicCount, 30);

    final scenarios = data['scenarios'] as List;
    expect(scenarios, isNotEmpty);
    for (final s in scenarios) {
      final scenario = s as Map<String, dynamic>;
      for (final st in scenario['steps'] as List) {
        final options = (st as Map<String, dynamic>)['options'] as List;
        expect(options.length, 4);
        expect(
          options.where((o) => (o as Map<String, dynamic>)['correct'] == true),
          hasLength(1),
        );
        for (final o in options) {
          expect(verses.containsKey((o as Map<String, dynamic>)['verse']),
              isTrue);
        }
      }
    }
  });
}
