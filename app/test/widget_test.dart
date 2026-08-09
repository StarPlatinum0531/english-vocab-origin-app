import 'package:english_vocab_origin/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('vocabulary list loads sample words from local JSON', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EnglishVocabOriginApp());
    await tester.pumpAndSettle();

    expect(find.text('English Vocabulary Origin App'), findsOneWidget);
    expect(find.text('require'), findsOneWidget);
    expect(find.text('provide'), findsOneWidget);
    expect(find.textContaining('ZH:'), findsNothing);

    await tester.tap(find.text('require'));
    await tester.pumpAndSettle();

    expect(find.text('Vocabulary Detail'), findsOneWidget);
    expect(find.text('REQUIRE'), findsWidgets);
    expect(find.text('WORD WORKSHOP'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('English Vocabulary Origin App'), findsOneWidget);
    expect(find.text('require'), findsOneWidget);
  });
}
