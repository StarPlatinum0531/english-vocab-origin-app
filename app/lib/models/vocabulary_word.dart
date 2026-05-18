class VocabularyWord {
  const VocabularyWord({
    required this.id,
    required this.word,
    required this.ipa,
    required this.meaningJa,
    required this.meaningZh,
    required this.originSummary,
    required this.rootOrPrefix,
    required this.exampleSentence,
    required this.exampleSentenceJa,
    required this.exampleSentenceZh,
    required this.difficulty,
    required this.tags,
  });

  final String id;
  final String word;
  final String ipa;
  final String meaningJa;
  final String meaningZh;
  final String originSummary;
  final String rootOrPrefix;
  final String exampleSentence;
  final String exampleSentenceJa;
  final String exampleSentenceZh;
  final String difficulty;
  final List<String> tags;

  factory VocabularyWord.fromJson(Map<String, Object?> json) {
    return VocabularyWord(
      id: _readString(json, 'id'),
      word: _readString(json, 'word'),
      ipa: _readString(json, 'ipa'),
      meaningJa: _readString(json, 'meaning_ja'),
      meaningZh: _readString(json, 'meaning_zh'),
      originSummary: _readString(json, 'origin_summary'),
      rootOrPrefix: _readString(json, 'root_or_prefix'),
      exampleSentence: _readString(json, 'example_sentence'),
      exampleSentenceJa: _readString(json, 'example_sentence_ja'),
      exampleSentenceZh: _readString(json, 'example_sentence_zh'),
      difficulty: _readString(json, 'difficulty'),
      tags: _readStringList(json, 'tags'),
    );
  }

  static String _readString(Map<String, Object?> json, String key) {
    final value = json[key];
    return value is String ? value : '';
  }

  static List<String> _readStringList(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! List) {
      return const [];
    }

    return value.whereType<String>().toList(growable: false);
  }
}
