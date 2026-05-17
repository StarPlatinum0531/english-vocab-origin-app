import 'package:english_vocab_origin/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('starter screen shows the app title', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EnglishVocabOriginApp());

    expect(find.text('English Vocabulary Origin App'), findsOneWidget);
  });
}
