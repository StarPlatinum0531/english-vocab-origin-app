import 'package:english_vocab_origin/data/local_vocabulary_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses vocabulary words from JSON text', () {
    const jsonText = '''
[
  {
    "id": "provide",
    "word": "provide",
    "ipa": "/prəˈvaɪd/",
    "meaning_ja": "提供する",
    "meaning_zh": "提供",
    "origin_summary": "From Latin providere.",
    "root_or_prefix": "pro- + vide",
    "example_sentence": "The company provides training.",
    "example_sentence_ja": "その会社は研修を提供しています。",
    "example_sentence_zh": "那家公司提供培训。",
    "difficulty": "beginner-intermediate",
    "tags": ["TOEIC", "verb"]
  }
]
''';

    final words = const LocalVocabularyService().parseWords(jsonText);

    expect(words, hasLength(1));
    expect(words.single.word, 'provide');
    expect(words.single.tags, ['TOEIC', 'verb']);
  });
}
