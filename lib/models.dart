class VersePart {
  const VersePart({required this.verse, required this.text});

  final int verse;
  final String text;

  factory VersePart.fromJson(Map<String, dynamic> json) =>
      VersePart(verse: json['verse'] as int, text: json['text'] as String);
}

class Verse {
  Verse({
    required this.id,
    required this.reference,
    required this.book,
    required this.chapter,
    required this.parts,
    required this.text,
    required this.before,
    required this.after,
    required this.series,
    required this.topic,
    required this.note,
  });

  final String id;
  final String reference;
  final String book;
  final int chapter;
  final List<VersePart> parts;
  final String text;
  final String before;
  final String after;
  final String series;
  final String topic;
  final String note;

  /// Short label like "A1".
  String get number => id;

  factory Verse.fromJson(Map<String, dynamic> json) => Verse(
        id: json['id'] as String,
        reference: json['reference'] as String,
        book: json['book'] as String,
        chapter: json['chapter'] as int,
        parts: (json['verses'] as List)
            .map((e) => VersePart.fromJson(e as Map<String, dynamic>))
            .toList(),
        text: json['text'] as String,
        before: (json['before'] as String?) ?? '',
        after: (json['after'] as String?) ?? '',
        series: json['series'] as String,
        topic: json['topic'] as String,
        note: json['note'] as String,
      );
}

class Topic {
  Topic({
    required this.title,
    required this.context,
    required this.points,
    required this.use,
    required this.caution,
    required this.verses,
    required this.series,
  });

  final String title;
  final String context;
  final List<String> points;
  final String use;
  final String caution;
  final List<Verse> verses;
  final String series;

  factory Topic.fromJson(Map<String, dynamic> json, String seriesId) => Topic(
        title: json['title'] as String,
        context: json['context'] as String,
        points: (json['points'] as List).cast<String>(),
        use: json['use'] as String,
        caution: json['caution'] as String,
        verses: (json['verses'] as List)
            .map((e) => Verse.fromJson(e as Map<String, dynamic>))
            .toList(),
        series: seriesId,
      );
}

class Series {
  Series({required this.id, required this.title, required this.topics});

  final String id;
  final String title;
  final List<Topic> topics;

  List<Verse> get verses => [for (final t in topics) ...t.verses];

  factory Series.fromJson(Map<String, dynamic> json) => Series(
        id: json['id'] as String,
        title: json['title'] as String,
        topics: (json['topics'] as List)
            .map((e) =>
                Topic.fromJson(e as Map<String, dynamic>, json['id'] as String))
            .toList(),
      );
}

class ScenarioOption {
  ScenarioOption({
    required this.verse,
    required this.correct,
    required this.feedback,
  });

  final String verse;
  final bool correct;
  final String feedback;

  factory ScenarioOption.fromJson(Map<String, dynamic> json) => ScenarioOption(
        verse: json['verse'] as String,
        correct: json['correct'] as bool,
        feedback: json['feedback'] as String,
      );
}

class ScenarioStep {
  ScenarioStep({
    required this.situation,
    required this.question,
    required this.options,
  });

  final String situation;
  final String question;
  final List<ScenarioOption> options;

  factory ScenarioStep.fromJson(Map<String, dynamic> json) => ScenarioStep(
        situation: json['situation'] as String,
        question: json['question'] as String,
        options: (json['options'] as List)
            .map((e) => ScenarioOption.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class Scenario {
  Scenario({
    required this.id,
    required this.title,
    required this.description,
    required this.steps,
  });

  final String id;
  final String title;
  final String description;
  final List<ScenarioStep> steps;

  factory Scenario.fromJson(Map<String, dynamic> json) => Scenario(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        steps: (json['steps'] as List)
            .map((e) => ScenarioStep.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class TmsData {
  TmsData({
    required this.series,
    required this.scenarios,
    required this.copyright,
    required this.tmsNotice,
  });

  final List<Series> series;
  final List<Scenario> scenarios;
  final String copyright;
  final String tmsNotice;

  late final Map<String, Verse> versesById = {
    for (final s in series)
      for (final v in s.verses) v.id: v,
  };

  late final Map<String, Series> seriesById = {
    for (final s in series) s.id: s,
  };

  List<Verse> get allVerses => [for (final s in series) ...s.verses];

  factory TmsData.fromJson(Map<String, dynamic> json) => TmsData(
        series: (json['series'] as List)
            .map((e) => Series.fromJson(e as Map<String, dynamic>))
            .toList(),
        scenarios: (json['scenarios'] as List)
            .map((e) => Scenario.fromJson(e as Map<String, dynamic>))
            .toList(),
        copyright: json['copyright'] as String,
        tmsNotice: json['tmsNotice'] as String,
      );
}
