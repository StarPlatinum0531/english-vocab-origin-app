import 'package:english_vocab_origin/data/local_vocabulary_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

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
    expect(words.single.coreImageJa, isEmpty);
    expect(words.single.relatedWords, isEmpty);
  });

  test('loads detail content for require, provide, and reduce', () async {
    final words = await const LocalVocabularyService().loadWords();
    final wordsById = {for (final word in words) word.id: word};

    expect(
      wordsById['require']?.illustrationAsset,
      'assets/images/require_memory_story.png',
    );
    expect(wordsById['require']?.relatedWords, ['requirement', 'required']);
    expect(wordsById['provide']?.coreImageJa, '先のことを見て、必要なものを前もって差し出す');
    expect(wordsById['provide']?.commonPhrase, 'provide support');
    expect(wordsById['reduce']?.relatedWords, ['reduction', 'reduced']);
    expect(wordsById['reduce']?.commonPhrase, 'reduce costs');
    expect(wordsById['improve']?.coreImageJa, isEmpty);
  });
}
