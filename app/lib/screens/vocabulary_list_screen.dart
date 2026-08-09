import 'package:english_vocab_origin/data/local_vocabulary_service.dart';
import 'package:english_vocab_origin/models/vocabulary_word.dart';
import 'package:english_vocab_origin/screens/vocabulary_detail_screen.dart';
import 'package:flutter/material.dart';

class VocabularyListScreen extends StatelessWidget {
  const VocabularyListScreen({
    super.key,
    this.vocabularyService = const LocalVocabularyService(),
  });

  final LocalVocabularyService vocabularyService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('English Vocabulary Origin App')),
      body: FutureBuilder<List<VocabularyWord>>(
        future: vocabularyService.loadWords(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Vocabulary data could not load.'));
          }

          final words = snapshot.data ?? const <VocabularyWord>[];
          if (words.isEmpty) {
            return const Center(child: Text('No vocabulary words yet.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: words.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return VocabularyWordTile(word: words[index]);
            },
          );
        },
      ),
    );
  }
}

class VocabularyWordTile extends StatelessWidget {
  const VocabularyWordTile({super.key, required this.word});

  final VocabularyWord word;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => VocabularyDetailScreen(word: word),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(word.word, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(word.ipa, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 8),
              Text('JA: ${word.meaningJa}'),
              const SizedBox(height: 8),
              Text(word.originSummary),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  Chip(label: Text(word.difficulty)),
                  for (final tag in word.tags) Chip(label: Text(tag)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
