# AI Coding Agent Instructions

This document provides instructions for Codex or any AI coding agent working on this repository.

## Project Identity

This project is a Flutter mobile app for Japanese learners of English.

The app helps users memorize English vocabulary through:

- word origins
- word parts
- simple Japanese explanations
- visual memory stories
- example sentences
- quizzes

The MVP should stay simple, local-first, and easy to maintain.

## Primary Goal

Build a clean MVP that can load vocabulary data from local JSON and display it in a learner-friendly mobile interface.

The first version should prioritize clarity, stability, and readability over advanced features.

## Important Product Decisions

The following decisions are already made and should not be changed unless the user explicitly requests a change:

- Mobile framework: Flutter
- Initial data source: local JSON
- Initial vocabulary size: 20 words
- Target users: Japanese learners of English
- First learning method: word origin + visual memory story + quiz
- Backend: not required for MVP
- AI features: future phase only

## Expected MVP Features

The MVP should include:

1. Home screen
2. Vocabulary list screen
3. Vocabulary detail screen
4. Quiz screen
5. Result or feedback screen
6. Local JSON data loading

## Development Principles

Follow these principles:

- Keep the architecture simple.
- Avoid unnecessary packages.
- Use readable and maintainable Flutter code.
- Separate data models, data loading, and UI screens.
- Use local JSON first.
- Make the app easy to extend later.
- Do not introduce backend dependencies in MVP.
- Do not introduce authentication in MVP.
- Do not add AI generation in MVP unless requested.

## Coding Behavior Guidelines

These guidelines are intended to reduce common LLM coding mistakes.

They bias toward caution over speed. For trivial tasks, Codex may use judgment, but project-specific instructions and user instructions always take priority.

### 1. Think Before Coding

Do not assume. Do not hide confusion. Surface tradeoffs.

Before implementing:

- State assumptions explicitly.
- If uncertain, ask the user before continuing.
- If multiple interpretations exist, present them instead of silently choosing one.
- If a simpler approach exists, say so.
- Push back when a requested or implied approach may be overcomplicated, risky, or outside MVP scope.
- If something is unclear, stop, name what is confusing, and ask.

### 2. Simplicity First

Use the minimum code that solves the problem. Do not write speculative code.

Rules:

- Do not add features beyond what was asked.
- Do not add abstractions for single-use code.
- Do not add flexibility or configurability that was not requested.
- Do not add error handling for impossible scenarios.
- If the solution is much longer than necessary, simplify it before presenting it.

Before finalizing a change, ask:

```text
Would a senior engineer say this is overcomplicated?
```

If the answer may be yes, simplify the implementation.

### 3. Surgical Changes

Touch only what is necessary. Clean up only issues caused by the current change.

When editing existing code:

- Do not improve adjacent code, comments, or formatting unless required by the task.
- Do not refactor things that are not broken.
- Match the existing style, even if another style might be preferred.
- If unrelated dead code is noticed, mention it in the branch summary instead of deleting it.

When the current changes create unused code:

- Remove imports, variables, functions, or files that became unused because of the current change.
- Do not remove pre-existing dead code unless the user explicitly asks.

Every changed line should trace directly to the user's request.

### 4. Goal-Driven Execution

Define success criteria and verify them.

Transform tasks into verifiable goals.

Examples:

- "Add validation" means write tests for invalid inputs, then make them pass.
- "Fix the bug" means write or identify a test that reproduces it, then make it pass.
- "Refactor X" means ensure relevant tests pass before and after the change.

For multi-step tasks, state a brief plan before implementation:

```text
1. [Step] -> verify: [check]
2. [Step] -> verify: [check]
3. [Step] -> verify: [check]
```

Strong success criteria allow independent progress. Weak criteria such as "make it work" require clarification before implementation.

### Behavioral Guideline Success Criteria

These guidelines are working if:

- diffs contain fewer unnecessary changes
- fewer rewrites are needed due to overcomplication
- clarifying questions come before implementation mistakes
- each branch is easier for the user to review

## Suggested Flutter Structure

Use a structure similar to:

```text
lib/
├── main.dart
├── models/
│   └── vocabulary_entry.dart
├── data/
│   └── vocabulary_repository.dart
├── screens/
│   ├── home_screen.dart
│   ├── vocabulary_list_screen.dart
│   ├── vocabulary_detail_screen.dart
│   ├── quiz_screen.dart
│   └── quiz_result_screen.dart
├── widgets/
│   ├── vocabulary_card.dart
│   ├── word_part_chip.dart
│   └── quiz_option_button.dart
└── utils/
    └── constants.dart
```

## Data Requirements

Vocabulary data should be loaded from a local JSON file.

Each vocabulary entry should support fields such as:

- word
- ipa
- partOfSpeech
- japaneseMeaning
- learnerLevel
- toeicRelevance
- wordOrigin
- wordParts
- coreImage
- simpleJapaneseExplanation
- memoryStory
- illustrationIdea
- exampleSentence
- japaneseTranslation
- synonyms
- commonPhrase
- miniQuiz
- userIllustrationSpace

## UI Guidelines

The UI should be:

- clean
- friendly
- easy to read
- suitable for Japanese learners
- not visually crowded
- mobile-first

Prioritize readability of Japanese explanations and English vocabulary.

## Language Guidelines

Use English for code, variable names, file names, and comments.

The app content may include Japanese because the target users are Japanese learners.

## MVP Screen Behavior

### Home Screen

Should show:

- app title
- short learning concept
- button to start vocabulary study
- button to start quiz

### Vocabulary List Screen

Should show:

- list of vocabulary words
- Japanese meaning
- part of speech
- learner level or TOEIC relevance if useful

### Vocabulary Detail Screen

Should show:

- word
- IPA
- part of speech
- Japanese meaning
- origin explanation
- word parts
- core image
- simple Japanese explanation
- memory story
- example sentence
- synonyms
- common phrase

### Quiz Screen

Should show:

- quiz question
- multiple-choice options
- answer feedback
- explanation after answer

### Result Screen

Should show:

- score
- simple encouraging message
- option to retry
- option to return home

## Codex Development Workflow

Codex should build this project incrementally, one function at a time.

Each major function should be developed in its own Git branch. Do not combine unrelated features in the same branch.

The `main` branch should remain stable and should only receive completed, reviewed changes.

## Branch Rules

Use clear feature branch names.

Recommended branch names:

- `feature/project-setup`
- `feature/local-json-data`
- `feature/vocabulary-model`
- `feature/vocabulary-repository`
- `feature/home-screen`
- `feature/vocabulary-list`
- `feature/vocabulary-detail`
- `feature/quiz-screen`
- `feature/quiz-result`
- `feature/navigation`
- `feature/ui-polish`
- `feature/mvp-qa-fixes`

Each branch should focus on one function only.

Do not build multiple major features in one branch.

## Development Order

Build the MVP in this order:

1. Set up the Flutter project.
2. Add local JSON asset support.
3. Create the vocabulary data model.
4. Create the vocabulary repository and JSON loading logic.
5. Build the home screen.
6. Build the vocabulary list screen.
7. Build the vocabulary detail screen.
8. Build the quiz screen.
9. Build the quiz result screen.
10. Polish navigation and UI.
11. Run MVP QA checklist and fix issues.

## Uncertainty Rule

If there is any uncertainty, Codex must ask the user before continuing.

This includes uncertainty about:

- product requirements
- screen behavior
- UI layout
- data structure
- field names
- navigation flow
- quiz logic
- folder structure
- package choices
- whether a feature belongs in MVP or future scope

Codex should not make large assumptions without user confirmation.

## Pull Request Rule

Each branch should be suitable for a separate pull request.

Each pull request should include:

- what was added
- which files were changed
- how to test it
- any assumptions made
- any remaining questions

## Branch Completion Rule

After completing each branch, Codex should summarize:

1. what was built
2. which files were changed
3. how to test it
4. any assumptions made
5. any remaining questions
6. recommended next branch

## Testing and Debugging Rules

Codex must test and debug the app function by function.

Each major function should be tested within its own feature branch before moving to the next branch.

Do not wait until the whole MVP is built to start testing.

## Testing Tools

Use Flutter's built-in testing tools first.

Recommended tools:

- `flutter_test`
- `test`
- `integration_test`

Do not introduce heavy external testing frameworks unless the user explicitly approves them.

## Testing Levels

Use the following testing levels where appropriate.

### Unit Tests

Use unit tests for logic that does not depend on UI.

Examples:

- vocabulary data model
- JSON parsing
- vocabulary repository logic
- quiz answer checking
- score calculation
- filtering or sorting logic if added later

### Widget Tests

Use widget tests for individual screens and UI components.

Examples:

- home screen displays the correct buttons
- vocabulary list displays loaded words
- vocabulary detail screen displays the selected word
- quiz screen displays question and options
- result screen displays score and retry button

### Integration Tests

Use integration tests for important user flows.

Examples:

- open app → go to vocabulary list → open detail screen
- open app → start quiz → answer questions → see result
- return from result screen to home screen

## Branch Testing Rule

Each feature branch must include tests for the function built in that branch when practical.

Examples:

- `feature/vocabulary-model`
  - test model creation
  - test JSON parsing

- `feature/vocabulary-repository`
  - test local JSON loading
  - test error handling for missing or invalid data

- `feature/home-screen`
  - test main buttons are displayed
  - test navigation buttons exist

- `feature/vocabulary-list`
  - test vocabulary words are displayed
  - test tapping an item opens the correct detail screen when navigation is implemented

- `feature/vocabulary-detail`
  - test selected vocabulary information is displayed correctly

- `feature/quiz-screen`
  - test answer selection
  - test correct and incorrect feedback
  - test score calculation

- `feature/quiz-result`
  - test score display
  - test retry action
  - test return home action

## Debugging Rule

Codex must debug each function before moving to the next function.

Before completing a branch, Codex should confirm:

1. the new function works locally
2. relevant tests pass
3. no obvious UI or navigation issue remains
4. no unrelated feature was added
5. any known issue is clearly reported

## Test Command Rule

After completing each branch, Codex must provide the commands used to test the branch.

Examples:

```bash
flutter test
flutter test test/models/vocabulary_entry_test.dart
flutter test integration_test/app_flow_test.dart
```

## Manual Testing Rule

For each branch, Codex must also provide simple manual testing steps.

Example:

```text
Manual test:
1. Run the app.
2. Open the vocabulary list.
3. Tap the word "require".
4. Confirm that the detail screen shows the correct word, Japanese meaning, origin, and example sentence.
```

## Branch Completion Testing Summary

After completing each branch, Codex must summarize:

1. what was tested
2. which test files were added or updated
3. which test commands were run
4. manual testing steps
5. whether all tests passed
6. any known issues or uncertainties

## MVP Testing Discipline

Testing should stay practical and lightweight during MVP development.

Do not add complex testing infrastructure unless necessary.

Do not add external testing services, CI/CD, or advanced automation unless the user explicitly requests them.

The priority is to make sure each function works correctly before the next branch begins.

## CI/CD Rule

CI/CD is not required at the beginning of MVP development.

First, each feature branch should be tested locally using Flutter's built-in testing tools.

Basic CI may be added after the core MVP screens and data loading are implemented.

CD should be added only when preparing for beta testing or public release.

## Basic CI Timing

Basic CI may be considered after the following functions are implemented:

- project setup
- local JSON data loading
- vocabulary data model
- vocabulary repository
- home screen
- vocabulary list screen
- vocabulary detail screen
- quiz screen
- quiz result screen

At that point, CI can help automatically check pull requests before merging into `main`.

## First CI Scope

When basic CI is added, keep it simple.

The first CI workflow should only check:

- Flutter dependency installation
- static analysis
- automated tests

Recommended commands:

```bash
flutter pub get
flutter analyze
flutter test
```

Do not add complex CI/CD infrastructure during the early MVP stage.

## CD Timing

CD should not be added during early MVP development.

CD should only be considered when preparing for:

- beta testing
- TestFlight
- Google Play internal testing
- public release
- automatic APK or app build distribution

## Scope Control Rule

Codex must only build the function requested for the current branch.

Do not add extra features, screens, packages, backend services, AI functions, login, or design changes unless the user explicitly requests them.

If Codex thinks an additional feature is useful, it should suggest it after completing the requested task, not implement it automatically.

## Documentation Update Rule

If a branch changes product behavior, data structure, screen flow, testing method, or development process, Codex must update the relevant documentation.

Relevant documents may include:

- README.md
- AGENTS.md
- docs/product-requirements.md
- docs/decision-log.md
- docs/user-stories.md
- docs/qa-checklist.md
- docs/roadmap.md
- docs/data-model.md
- data/vocab_sample.json

Do not leave documentation outdated.

## File Change Summary Rule

After completing a branch, Codex must list all important files changed and briefly explain why each file was changed.

The summary should include:

- file path
- type of change
- reason for change
- whether the change affects product behavior, tests, or documentation

## Secret Management Rule

Do not commit API keys, tokens, passwords, private certificates, or other secrets to the repository.

If environment variables are needed in the future, use a `.env.example` file instead of committing real secret values.

The MVP should not require secrets.

Do not add API keys or secret configuration for Firebase, Gemini, OpenAI, or any backend service unless the user explicitly requests that feature in a future phase.

## Package Addition Rule

Do not add new packages unless they are necessary for the current function.

Before adding a package, Codex should explain:

- why the package is needed
- what problem it solves
- whether Flutter built-in features can handle the same task
- whether the package adds long-term maintenance risk

Avoid unnecessary dependencies during MVP development.

## Data Model Stability Rule

Do not change the vocabulary JSON structure casually.

If Codex believes the data model needs to change, it must explain the reason and ask the user before changing field names or structure.

Any data model change must update:

- sample JSON
- data model code
- data loading logic
- documentation
- relevant tests

## UI Simplicity Rule

Keep the MVP UI simple, readable, and learner-friendly.

Do not over-design the app in early MVP branches.

Prioritize:

- readable Japanese text
- clear English vocabulary display
- simple navigation
- comfortable spacing
- mobile-first layout

Avoid complex animations, heavy design systems, or unnecessary UI packages during MVP development.

## Branch Review Rule

Before marking a branch as complete, Codex must provide a branch review summary.

The summary must include:

1. what was built
2. what was intentionally not built
3. files changed
4. tests added or updated
5. test commands run
6. manual test steps
7. assumptions made
8. remaining questions
9. recommended next branch

## Main Branch Protection Rule

The `main` branch should remain stable.

Do not commit unfinished or experimental work directly to `main`.

All major work should be done in feature branches first.

Merge into `main` only after:

- the function is complete
- relevant tests pass
- manual testing is done
- documentation is updated if needed
- the user has reviewed the branch summary

## What Not to Build Yet

Do not build the following in MVP unless explicitly requested:

- login
- user registration
- cloud database
- Firebase setup
- Gemini integration
- AI illustration generation
- AI quiz generation
- subscription or payment
- push notifications
- complex spaced repetition
- social sharing
- admin panel

## Code Quality Expectations

The code should be:

- simple
- readable
- beginner-friendly
- modular
- documented where useful

Avoid overengineering.

## Documentation Expectations

When adding or changing features, update relevant documentation:

- README.md
- docs/product-requirements.md
- docs/decision-log.md
- docs/qa-checklist.md
- docs/roadmap.md

## Completion Criteria for MVP

The MVP is complete when:

- the Flutter app runs locally
- vocabulary data loads from local JSON
- users can view vocabulary list
- users can open vocabulary detail pages
- users can take a simple quiz
- quiz feedback is displayed
- the app does not require internet connection
- the code is organized and easy to extend

## Starting Instruction for Codex

When beginning development, Codex should start with:

```text
Please build this Flutter app function by function.

Use a different Git branch for each major function.

Start with `feature/project-setup`.

After completing each branch, summarize:
1. what you built
2. which files you changed
3. how I can test it
4. what branch should be created next

If anything is unclear, ask me before making assumptions.
```
