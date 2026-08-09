import 'package:english_vocab_origin/screens/vocabulary_list_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const EnglishVocabOriginApp());
}

class EnglishVocabOriginApp extends StatelessWidget {
  const EnglishVocabOriginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English Vocabulary Origin App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const VocabularyListScreen(),
    );
  }
}
