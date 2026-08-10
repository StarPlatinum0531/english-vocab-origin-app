import 'package:english_vocab_origin/models/vocabulary_word.dart';
import 'package:english_vocab_origin/screens/vocabulary_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const word = VocabularyWord(
    id: 'require',
    word: 'require',
    ipa: '/rɪˈkwaɪər/',
    meaningJa: '必要とする、要求する',
    meaningZh: '需要，要求',
    originSummary: 'From Latin requirere, meaning to seek or ask for again.',
    rootOrPrefix: 're- = again / back, quire = seek / ask',
    exampleSentence: 'This job requires strong communication skills.',
    exampleSentenceJa: 'この仕事は高いコミュニケーション能力を必要とします。',
    exampleSentenceZh: '这份工作需要很强的沟通能力。',
    difficulty: 'beginner-intermediate',
    tags: ['TOEIC', 'business', 'verb'],
    coreImageJa: '何かを求めて、もう一度探しに行く',
    simpleExplanationJa: '何かをするために、それが必要だと言うときに使います。',
    memoryStoryJa: '先生がリストを確認して「この授業には教科書が必要です」と言う。',
    illustrationAsset: 'assets/images/require_memory_story.png',
    relatedWords: ['requirement', 'required'],
    commonPhrase: 'require approval',
  );

  testWidgets('shows the selected word learning content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: VocabularyDetailScreen(word: word)),
    );

    expect(find.text('REQUIRE'), findsWidgets);
    expect(find.text('/rɪˈkwaɪər/'), findsOneWidget);
    expect(find.text('必要とする・要求する'), findsOneWidget);
    expect(find.text('re-'), findsOneWidget);
    expect(find.text('quire'), findsOneWidget);
    expect(find.text('何かを求めて、もう一度探しに行く'), findsOneWidget);
    expect(find.text('requirement'), findsOneWidget);
    expect(find.text('require approval'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(
      find.text('This job requires strong communication skills.'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.text('Mini Quiz'),
      300,
      scrollable: find.byType(Scrollable),
    );
    await tester.tap(find.text('Mini Quiz'));
    await tester.pump();

    expect(find.text('Mini Quiz は次のステップで追加します。'), findsOneWidget);
  });

  testWidgets('omits empty optional detail sections safely', (
    WidgetTester tester,
  ) async {
    const wordWithoutDetails = VocabularyWord(
      id: 'improve',
      word: 'improve',
      ipa: '/ɪmˈpruːv/',
      meaningJa: '改善する、向上する',
      meaningZh: '改善，提高',
      originSummary: 'Related to making something better.',
      rootOrPrefix: 'im- = into, prove = test / show value',
      exampleSentence: 'We need to improve customer service.',
      exampleSentenceJa: '私たちは顧客サービスを改善する必要があります。',
      exampleSentenceZh: '我们需要改善客户服务。',
      difficulty: 'beginner-intermediate',
      tags: ['TOEIC', 'business', 'verb'],
    );

    await tester.pumpWidget(
      const MaterialApp(home: VocabularyDetailScreen(word: wordWithoutDetails)),
    );

    expect(find.byType(Image), findsNothing);
    expect(find.text('RELATED WORDS'), findsNothing);
    expect(find.text('COMMON PHRASE'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows related words without an empty common phrase', (
    WidgetTester tester,
  ) async {
    const wordWithRelatedOnly = VocabularyWord(
      id: 'improve',
      word: 'improve',
      ipa: '/ɪmˈpruːv/',
      meaningJa: '改善する、向上する',
      meaningZh: '改善，提高',
      originSummary: 'Related to making something better.',
      rootOrPrefix: 'im- = into, prove = test / show value',
      exampleSentence: 'We need to improve customer service.',
      exampleSentenceJa: '私たちは顧客サービスを改善する必要があります。',
      exampleSentenceZh: '我们需要改善客户服务。',
      difficulty: 'beginner-intermediate',
      tags: ['TOEIC', 'business', 'verb'],
      relatedWords: ['improvement'],
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: VocabularyDetailScreen(word: wordWithRelatedOnly),
      ),
    );

    expect(find.text('RELATED WORDS'), findsOneWidget);
    expect(find.text('improvement'), findsOneWidget);
    expect(find.text('COMMON PHRASE'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
