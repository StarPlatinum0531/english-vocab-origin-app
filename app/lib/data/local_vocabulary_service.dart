import 'dart:convert';

import 'package:english_vocab_origin/models/vocabulary_word.dart';
import 'package:flutter/services.dart';

class LocalVocabularyService {
  const LocalVocabularyService({this.assetPath = 'assets/data/words.json'});

  final String assetPath;

  Future<List<VocabularyWord>> loadWords() async {
    final jsonText = await rootBundle.loadString(assetPath);
    return parseWords(jsonText);
  }

  List<VocabularyWord> parseWords(String jsonText) {
    final decoded = jsonDecode(jsonText);
    if (decoded is! List) {
      return const [];
    }

    return decoded
        .whereType<Map<String, Object?>>()
        .map(VocabularyWord.fromJson)
        .toList(growable: false);
  }
}
