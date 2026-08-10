import 'package:english_vocab_origin/models/vocabulary_word.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('creates a vocabulary word from JSON', () {
    final word = VocabularyWord.fromJson({
      'id': 'require',
      'word': 'require',
      'ipa': '/rɪˈkwaɪər/',
      'meaning_ja': '必要とする',
      'meaning_zh': '需要',
      'origin_summary': 'From Latin requirere.',
      'root_or_prefix': 're- + quire',
      'example_sentence': 'This job requires skill.',
      'example_sentence_ja': 'この仕事は能力を必要とします。',
      'example_sentence_zh': '这份工作需要能力。',
      'difficulty': 'beginner-intermediate',
      'tags': ['TOEIC', 'verb'],
      'core_image_ja': '何かを求めて、もう一度探しに行く',
      'simple_explanation_ja': '必要なものがあるときに使います。',
      'memory_story_ja': '先生が必要な教科書を確認する。',
      'illustration_asset': 'assets/images/require_memory_story.png',
      'related_words': ['requirement', 'required'],
      'common_phrase': 'require approval',
    });

    expect(word.id, 'require');
    expect(word.meaningJa, '必要とする');
    expect(word.meaningZh, '需要');
    expect(word.tags, ['TOEIC', 'verb']);
    expect(word.coreImageJa, '何かを求めて、もう一度探しに行く');
    expect(word.simpleExplanationJa, '必要なものがあるときに使います。');
    expect(word.memoryStoryJa, '先生が必要な教科書を確認する。');
    expect(word.illustrationAsset, 'assets/images/require_memory_story.png');
    expect(word.relatedWords, ['requirement', 'required']);
    expect(word.commonPhrase, 'require approval');
  });

  test('uses safe defaults for missing or malformed detail fields', () {
    final word = VocabularyWord.fromJson({
      'illustration_asset': 42,
      'related_words': 'not a list',
      'common_phrase': null,
    });

    expect(word.coreImageJa, isEmpty);
    expect(word.simpleExplanationJa, isEmpty);
    expect(word.memoryStoryJa, isEmpty);
    expect(word.illustrationAsset, isEmpty);
    expect(word.relatedWords, isEmpty);
    expect(word.commonPhrase, isEmpty);
  });
}
