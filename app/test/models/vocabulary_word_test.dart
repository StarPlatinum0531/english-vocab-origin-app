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
    });

    expect(word.id, 'require');
    expect(word.meaningJa, '必要とする');
    expect(word.meaningZh, '需要');
    expect(word.tags, ['TOEIC', 'verb']);
  });
}
