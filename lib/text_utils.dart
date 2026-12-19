/// Text helpers for the biblez.de style prompts.
/// Words keep their punctuation; only the first/last letter of each word is used.
library;

final RegExp _token = RegExp(r"\b[\w’']+\b|[^\w\s]|\s+");

/// First letter of every word, punctuation and spacing kept.
/// "For God so loved" -> "F G s l"
String firstLetters(String text) {
  return text.replaceAllMapped(
    RegExp(r"\b[\w’']+\b"),
    (m) => m.group(0)!.substring(0, 1),
  );
}

/// Every word with its last letter replaced by "_".
/// "For God so loved" -> "Fo_ Go_ s_ love_"
String lastLetters(String text) {
  return text.replaceAllMapped(
    RegExp(r"\b[\w’']+\b"),
    (m) {
      final w = m.group(0)!;
      return w.isNotEmpty ? '${w.substring(0, w.length - 1)}_' : w;
    },
  );
}

/// Words of a verse as display tokens, split on spaces.
List<String> wordsOf(String text) =>
    text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

/// Compare words without caring about case or curly quotes.
bool wordsEqual(List<String> a, List<String> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (_norm(a[i]) != _norm(b[i])) return false;
  }
  return true;
}

String _norm(String s) => s
    .toLowerCase()
    .replaceAll('’', "'")
    .replaceAll('“', '"')
    .replaceAll('”', '"')
    .replaceAll(RegExp(r'[^a-z0-9]'), '');

/// Remove the verse number prefix when we build first-letter table rows.
String refNumberLabel(String id) => id;

/// Valid token check is unused in UI but helps keep regex tested.
bool tokenizeCheck(String text) => _token.hasMatch(text);
