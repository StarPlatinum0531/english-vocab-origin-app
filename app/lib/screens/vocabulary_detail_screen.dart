import 'package:english_vocab_origin/models/vocabulary_word.dart';
import 'package:flutter/material.dart';

class VocabularyDetailScreen extends StatelessWidget {
  const VocabularyDetailScreen({super.key, required this.word});

  final VocabularyWord word;

  static const _background = Color(0xFFFFFCF4);
  static const _ink = Color(0xFF073B3E);
  static const _teal = Color(0xFF087C78);
  static const _mint = Color(0xFFDDEFE9);
  static const _coral = Color(0xFFF36F5E);
  static const _paperBorder = Color(0xFFEADDBF);

  @override
  Widget build(BuildContext context) {
    final parts = _parseWordParts(word.rootOrPrefix);
    final extra = _DetailContent.forWord(word);

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _teal,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: 48,
        leading: const BackButton(),
        title: const Text(
          'Vocabulary Detail',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _teal),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(12, 18, 12, 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: _WordHeader(word: word),
                  ),
                  const SizedBox(height: 20),
                  _WorkshopPanel(word: word, parts: parts, extra: extra),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WordHeader extends StatelessWidget {
  const _WordHeader({required this.word});

  final VocabularyWord word;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            word.word.toUpperCase(),
            style: const TextStyle(
              color: VocabularyDetailScreen._ink,
              fontSize: 48,
              fontWeight: FontWeight.w900,
              height: 1,
              letterSpacing: 0.8,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Flexible(
              child: Text(
                word.ipa,
                style: const TextStyle(
                  color: Color(0xFF3D4141),
                  fontSize: 20,
                  height: 1.1,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: VocabularyDetailScreen._coral.withValues(alpha: 0.08),
                border: Border.all(
                  color: VocabularyDetailScreen._coral.withValues(alpha: 0.45),
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                _partOfSpeech(word.tags),
                style: const TextStyle(
                  color: VocabularyDetailScreen._coral,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          word.meaningJa.replaceAll('、', '・'),
          style: const TextStyle(
            color: VocabularyDetailScreen._teal,
            fontSize: 24,
            fontWeight: FontWeight.w800,
            height: 1.25,
          ),
        ),
      ],
    );
  }
}

class _WorkshopPanel extends StatelessWidget {
  const _WorkshopPanel({
    required this.word,
    required this.parts,
    required this.extra,
  });

  final VocabularyWord word;
  final List<_WordPart> parts;
  final _DetailContent extra;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 14),
          padding: const EdgeInsets.fromLTRB(12, 38, 12, 14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFDF8),
            border: Border.all(
              color: VocabularyDetailScreen._paperBorder,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              if (parts.length >= 2)
                _WordEquation(
                  first: parts[0],
                  second: parts[1],
                  word: word.word,
                )
              else
                Text(
                  word.rootOrPrefix,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              const SizedBox(height: 10),
              Text(
                extra.originLine ?? word.originSummary,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: VocabularyDetailScreen._ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
              if (extra.illustrationAsset != null) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AspectRatio(
                    aspectRatio: 2.12,
                    child: Image.asset(
                      extra.illustrationAsset!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
              if (extra.memoryStoryJa.isNotEmpty) ...[
                const SizedBox(height: 9),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: VocabularyDetailScreen._mint.withValues(alpha: 0.62),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.menu_book_outlined,
                        color: VocabularyDetailScreen._teal,
                        size: 22,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '記憶のストーリー',
                              style: TextStyle(
                                color: VocabularyDetailScreen._ink,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              extra.memoryStoryJa,
                              style: const TextStyle(
                                fontSize: 11,
                                height: 1.25,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const _SectionDivider(),
              _LearningPoint(
                icon: Icons.track_changes_rounded,
                title: extra.coreImageJa,
                body: extra.simpleExplanationJa,
              ),
              const _SectionDivider(),
              _LearningPoint(
                icon: Icons.chat_bubble_rounded,
                title: word.exampleSentence,
                body: word.exampleSentenceJa,
                emphasizedWord: word.word,
              ),
              if (extra.relatedWords.isNotEmpty) ...[
                const _SectionDivider(),
                _RelatedContent(extra: extra),
              ],
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Mini Quiz は次のステップで追加します。')),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: VocabularyDetailScreen._teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  icon: const Icon(Icons.menu_book_rounded),
                  label: const Text('Mini Quiz'),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: VocabularyDetailScreen._teal,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'WORD WORKSHOP',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WordEquation extends StatelessWidget {
  const _WordEquation({
    required this.first,
    required this.second,
    required this.word,
  });

  final _WordPart first;
  final _WordPart second;
  final String word;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _WordPartBox(part: first)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Text(
            '+',
            style: TextStyle(
              color: VocabularyDetailScreen._teal,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Expanded(child: _WordPartBox(part: second)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Text(
            '=',
            style: TextStyle(
              color: VocabularyDetailScreen._teal,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Container(
            height: 68,
            padding: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: VocabularyDetailScreen._teal,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                word.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WordPartBox extends StatelessWidget {
  const _WordPartBox({required this.part});

  final _WordPart part;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      decoration: BoxDecoration(
        color: VocabularyDetailScreen._mint,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              part.part,
              style: const TextStyle(
                color: VocabularyDetailScreen._ink,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 5),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              part.meaning,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _LearningPoint extends StatelessWidget {
  const _LearningPoint({
    required this.icon,
    required this.title,
    required this.body,
    this.emphasizedWord,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? emphasizedWord;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: VocabularyDetailScreen._mint,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: VocabularyDetailScreen._teal, size: 20),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _EmphasizedText(text: title, emphasizedWord: emphasizedWord),
              const SizedBox(height: 3),
              Text(body, style: const TextStyle(fontSize: 11.5, height: 1.25)),
            ],
          ),
        ),
      ],
    );
  }
}

class _EmphasizedText extends StatelessWidget {
  const _EmphasizedText({required this.text, this.emphasizedWord});

  final String text;
  final String? emphasizedWord;

  @override
  Widget build(BuildContext context) {
    final word = emphasizedWord;
    final index = word == null ? -1 : text.toLowerCase().indexOf(word);
    final baseStyle = const TextStyle(
      color: Color(0xFF151919),
      fontSize: 14,
      fontWeight: FontWeight.w700,
      height: 1.25,
    );

    if (index < 0 || word == null) {
      return Text(text, style: baseStyle);
    }

    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: [
          TextSpan(text: text.substring(0, index)),
          TextSpan(
            text: text.substring(index, index + word.length),
            style: const TextStyle(color: VocabularyDetailScreen._teal),
          ),
          TextSpan(text: text.substring(index + word.length)),
        ],
      ),
    );
  }
}

class _RelatedContent extends StatelessWidget {
  const _RelatedContent({required this.extra});

  final _DetailContent extra;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'RELATED WORDS',
                style: TextStyle(
                  color: VocabularyDetailScreen._teal,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  for (final word in extra.relatedWords)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: VocabularyDetailScreen._mint,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(word),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'COMMON PHRASE',
                style: TextStyle(
                  color: VocabularyDetailScreen._coral,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: VocabularyDetailScreen._coral.withValues(
                      alpha: 0.55,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(extra.commonPhrase),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Divider(height: 1, color: Color(0xFF78AAA7)),
    );
  }
}

class _WordPart {
  const _WordPart(this.part, this.meaning);

  final String part;
  final String meaning;
}

List<_WordPart> _parseWordParts(String value) {
  return value
      .split(',')
      .map((segment) {
        final sides = segment.split('=');
        if (sides.length < 2) {
          return _WordPart(segment.trim(), '');
        }
        return _WordPart(sides.first.trim(), sides.sublist(1).join('=').trim());
      })
      .toList(growable: false);
}

String _partOfSpeech(List<String> tags) {
  const partsOfSpeech = {'noun', 'verb', 'adjective', 'adverb', 'preposition'};
  return tags.firstWhere(
    (tag) => partsOfSpeech.contains(tag.toLowerCase()),
    orElse: () => 'word',
  );
}

class _DetailContent {
  const _DetailContent({
    required this.coreImageJa,
    required this.simpleExplanationJa,
    this.originLine,
    this.memoryStoryJa = '',
    this.illustrationAsset,
    this.relatedWords = const [],
    this.commonPhrase = '',
  });

  final String coreImageJa;
  final String simpleExplanationJa;
  final String? originLine;
  final String memoryStoryJa;
  final String? illustrationAsset;
  final List<String> relatedWords;
  final String commonPhrase;

  factory _DetailContent.forWord(VocabularyWord word) {
    if (word.id == 'require') {
      return const _DetailContent(
        coreImageJa: '何かを求めて、もう一度探しに行く',
        simpleExplanationJa: '何かをするために、それが必要だと言うときに使います。',
        originLine: 'Latin: requirere — to seek or ask for again',
        memoryStoryJa: '先生がリストを確認して「この授業には教科書が必要です」と言う。',
        illustrationAsset: 'assets/images/require_memory_story.png',
        relatedWords: ['requirement', 'required'],
        commonPhrase: 'require approval',
      );
    }

    return _DetailContent(
      coreImageJa: '「${word.meaningJa}」のイメージと語源をつなげよう',
      simpleExplanationJa: '${word.word} の成り立ちを例文と一緒に覚えましょう。',
    );
  }
}
