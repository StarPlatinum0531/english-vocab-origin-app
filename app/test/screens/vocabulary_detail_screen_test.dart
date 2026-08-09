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
}
