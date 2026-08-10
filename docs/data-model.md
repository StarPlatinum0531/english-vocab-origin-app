# Data Model

This document defines the vocabulary data structure for the English Vocabulary Origin App.

The MVP uses local JSON data. Codex should build the Flutter data model based on this document and `data/vocab_sample.json`.

## Purpose

The vocabulary data model supports origin-based vocabulary learning for Japanese learners of English.

Each vocabulary entry should include:

- basic word information
- Japanese meaning
- pronunciation
- word origin
- word parts
- visual memory support
- example sentence
- quiz data

## Data Source

For the MVP, vocabulary data should be stored in:

```text
data/vocab_sample.json
```

The Flutter app should load this file as a local asset.

For the first Flutter local JSON branch, the app uses a smaller starter asset:

```text
app/assets/data/words.json
```

This starter asset intentionally uses about 10 words and keeps the fields simple
while the app wiring is being built. It includes Japanese and Chinese meanings
so the UI can confirm multilingual local JSON loading.

## Starter Flutter Asset Fields

Each object in `app/assets/data/words.json` should include:

| Field | Type | Required | Description |
|---|---:|---:|---|
| `id` | string | yes | Unique ID for the vocabulary word |
| `word` | string | yes | English word |
| `ipa` | string | yes | IPA pronunciation |
| `meaning_ja` | string | yes | Japanese meaning |
| `meaning_zh` | string | yes | Chinese meaning |
| `origin_summary` | string | yes | Short word origin explanation |
| `root_or_prefix` | string | yes | Simple root or prefix explanation |
| `example_sentence` | string | yes | English example sentence |
| `example_sentence_ja` | string | yes | Japanese translation |
| `example_sentence_zh` | string | yes | Chinese translation |
| `difficulty` | string | yes | Beginner-friendly difficulty label |
| `tags` | array | yes | Simple labels such as TOEIC or business |
| `core_image_ja` | string | no | Japanese phrase that describes the word's core mental image |
| `simple_explanation_ja` | string | no | Short learner-friendly Japanese explanation |
| `memory_story_ja` | string | no | Japanese memory story for the detail screen |
| `illustration_asset` | string | no | Flutter asset path for an optional memory illustration |
| `related_words` | array | no | Related English words shown on the detail screen |
| `common_phrase` | string | no | Common phrase or collocation shown on the detail screen |

The starter asset currently provides these optional detail fields for
`require`, `provide`, and `reduce`. Other starter entries may omit them until
their content is prepared; the Flutter model supplies safe empty defaults.

## Top-Level JSON Structure

The JSON file should contain an array of vocabulary entries.

```json
[
  {
    "id": "require",
    "word": "require"
  }
]
```

## VocabularyEntry Model

Each vocabulary entry should follow this structure.

| Field | Type | Required | Description |
|---|---:|---:|---|
| `id` | string | yes | Unique ID for the vocabulary entry |
| `word` | string | yes | English word |
| `ipa` | string | yes | IPA pronunciation |
| `partOfSpeech` | string | yes | Part of speech |
| `japaneseMeaning` | string | yes | Main Japanese meaning |
| `learnerLevel` | string | yes | Learner level such as beginner or intermediate |
| `toeicRelevance` | string | yes | TOEIC usefulness level |
| `wordOrigin` | string | yes | Simple explanation of word origin |
| `wordParts` | array | yes | List of word parts |
| `coreImage` | string | yes | Core visual image for memory |
| `simpleJapaneseExplanation` | string | yes | Simple Japanese explanation for learners |
| `memoryStory` | string | yes | Visual memory story |
| `illustrationIdea` | string | yes | Suggested illustration idea |
| `exampleSentence` | string | yes | English example sentence |
| `japaneseTranslation` | string | yes | Japanese translation of the example sentence |
| `synonyms` | array | yes | Similar words |
| `commonPhrase` | string | yes | Common phrase or collocation |
| `miniQuiz` | object | yes | Mini quiz data |
| `userIllustrationSpace` | string | no | Placeholder text for future user drawing feature |

## WordPart Model

The `wordParts` field should be an array.

Each item should follow this structure.

| Field | Type | Required | Description |
|---|---:|---:|---|
| `part` | string | yes | Word part, prefix, root, suffix, or full word component |
| `meaning` | string | yes | Meaning of the word part |
| `note` | string | no | Simple explanation |

Example:

```json
"wordParts": [
  {
    "part": "re-",
    "meaning": "back / again",
    "note": "A prefix often meaning again or back."
  },
  {
    "part": "quire",
    "meaning": "seek / ask",
    "note": "Comes from a Latin root meaning to seek or ask."
  }
]
```

## MiniQuiz Model

The `miniQuiz` field should be an object.

| Field | Type | Required | Description |
|---|---:|---:|---|
| `question` | string | yes | Quiz question |
| `options` | array | yes | Multiple-choice options |
| `correctAnswer` | string | yes | Correct answer |
| `shortExplanation` | string | yes | Short explanation after answering |

Example:

```json
"miniQuiz": {
  "question": "What does 'require' mean?",
  "options": ["必要とする", "減らす", "購入する", "届ける"],
  "correctAnswer": "必要とする",
  "shortExplanation": "'Require' means to need something or make something necessary."
}
```

## Field Naming Rules

Use lower camel case for JSON field names.

Correct:

```json
"partOfSpeech"
```

Incorrect:

```json
"part_of_speech"
```

## ID Rules

The `id` should be:

- unique
- lowercase
- simple
- usually the same as the word

Example:

```json
"id": "require"
```

If the app later supports phrases, use hyphenated IDs.

Example:

```json
"id": "take-effort"
```

## Required MVP Fields

For MVP, Codex should treat these fields as required:

```text
id
word
ipa
partOfSpeech
japaneseMeaning
learnerLevel
toeicRelevance
wordOrigin
wordParts
coreImage
simpleJapaneseExplanation
memoryStory
illustrationIdea
exampleSentence
japaneseTranslation
synonyms
commonPhrase
miniQuiz
```

`userIllustrationSpace` is optional for MVP.

## Handling Missing Data

The app should not crash if optional fields are empty.

If a required field is missing, the app should show safe fallback text such as:

```text
No data available.
```

For arrays, if the value is empty, the app should display nothing or show:

```text
No related data yet.
```

## MVP Data Model Scope

The MVP data model should not include:

- user progress
- login information
- cloud sync data
- AI generation history
- payment data
- review scheduling data
- spaced repetition data

These may be added in future versions.

## Future Expansion Possibilities

Future versions may add fields such as:

```text
category
difficultyScore
isFavorite
reviewCount
lastReviewedAt
aiGeneratedStory
aiGeneratedIllustrationPrompt
tags
relatedWords
confusingWords
```

These should not be added to the MVP unless explicitly requested.

## Flutter Model Suggestion

Codex may create a model similar to:

```dart
class VocabularyEntry {
  final String id;
  final String word;
  final String ipa;
  final String partOfSpeech;
  final String japaneseMeaning;
  final String learnerLevel;
  final String toeicRelevance;
  final String wordOrigin;
  final List<WordPart> wordParts;
  final String coreImage;
  final String simpleJapaneseExplanation;
  final String memoryStory;
  final String illustrationIdea;
  final String exampleSentence;
  final String japaneseTranslation;
  final List<String> synonyms;
  final String commonPhrase;
  final MiniQuiz miniQuiz;
  final String? userIllustrationSpace;
}
```

Suggested related models:

```dart
class WordPart {
  final String part;
  final String meaning;
  final String? note;
}
```

```dart
class MiniQuiz {
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String shortExplanation;
}
```

## Asset Loading Requirement

The Flutter app should load the JSON file from local assets.

Suggested asset path:

```text
assets/data/vocab_sample.json
```

If the repository stores the source file at:

```text
data/vocab_sample.json
```

Codex may copy or reference it under Flutter assets when creating the app.

## Testing Requirements

Codex should add tests for:

- JSON parsing
- required fields
- word part parsing
- mini quiz parsing
- safe handling of missing optional fields

Recommended test examples:

```text
- VocabularyEntry can be created from valid JSON.
- wordParts are parsed correctly.
- miniQuiz options are parsed correctly.
- missing optional userIllustrationSpace does not crash the app.
```

## Data Model Change Rule

Do not change this data model casually.

If Codex believes the data model needs to change, Codex must explain the reason and ask the user before changing field names or structure.

Any data model change must update:

- `docs/data-model.md`
- `data/vocab_sample.json`
- Flutter model code
- JSON loading logic
- relevant tests
