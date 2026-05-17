# Decision Log

This document records important product and technical decisions for the English Vocabulary Origin App.

## Decision 001: Build a Mobile App

### Decision

The product will be built as a mobile app.

### Reason

Vocabulary learning is often done in short study sessions. A mobile app is suitable for daily review, commuting time, and quick quiz practice.

### Status

Accepted

---

## Decision 002: Use Flutter for the MVP

### Decision

Use Flutter as the mobile framework.

### Reason

Flutter is suitable because:

- it supports cross-platform mobile development
- it is good for visually rich learning apps
- it allows future iOS and Android support
- it has strong UI development capability
- it is suitable for future modification

### Status

Accepted

---

## Decision 003: Use Local JSON First

### Decision

Use local JSON as the first data source.

### Reason

Local JSON is best for the MVP because:

- it is simple
- it does not require backend setup
- it works offline
- it is easy to test
- it is easy to edit
- it can later be replaced by Firebase or an API

### Status

Accepted

---

## Decision 004: Do Not Build Backend in MVP

### Decision

The MVP will not include a backend.

### Reason

The first goal is to validate the learning experience, not backend infrastructure.

Avoiding backend development keeps the MVP focused and faster to build.

### Status

Accepted

---

## Decision 005: Add AI Features Later

### Decision

AI generation will be treated as a future feature, not part of the MVP.

### Possible AI Features

- AI-generated word origin explanation
- AI-generated memory story
- AI-generated illustration prompt
- AI-generated quiz questions
- personalized learning support

### Possible Technology

- Firebase AI Logic / Gemini
- Custom backend API
- OpenAI API
- Other LLM services

### Reason

AI features are valuable, but they add complexity. The MVP should first prove the core study flow.

### Status

Accepted

---

## Decision 006: Target Japanese English Learners First

### Decision

The first target users are Japanese learners of English.

### Reason

The app concept is based on simple Japanese explanations of English vocabulary. This makes the first user group clear and helps guide content style.

### Status

Accepted

---

## Decision 007: Focus on TOEIC and Practical Basic Vocabulary

### Decision

The first vocabulary set should focus on basic practical words with TOEIC relevance.

### Reason

TOEIC is a common English learning goal in Japan. Basic practical vocabulary also has wide usefulness.

### Status

Accepted

---

## Decision 008: Use Word Origin and Visual Memory as the Main Learning Method

### Decision

The app will teach vocabulary through word origins, word parts, and visual memory stories.

### Reason

This method helps users remember words more deeply than translation-only memorization.

### Status

Accepted

---

## Decision 009: Codex Will Be Used for Development Support

### Decision

Codex or another AI coding agent will be used to help build the app from GitHub documentation.

### Reason

The user wants to manage the project as product manager, SDLC tracker, and architect, while Codex helps with implementation.

### Status

Accepted

---

## Decision 010: Keep MVP Small

### Decision

The first MVP should be intentionally small.

### MVP Includes

- local JSON
- 20 vocabulary words
- vocabulary list
- vocabulary detail
- quiz
- simple result screen

### MVP Excludes

- login
- backend
- AI generation
- payment
- complex spaced repetition

### Reason

A small MVP makes it easier to build, test, and improve.

### Status

Accepted

---

## Decision 011: Build One Function per Branch

### Decision

Codex should build the app function by function, using a different Git branch for each major function.

### Reason

This keeps development organized and makes it easier to review, test, and merge changes safely.

It also helps separate each feature clearly, such as project setup, local JSON loading, vocabulary list, vocabulary detail, quiz screen, and result screen.

### Branch Strategy

Use `main` as the stable branch.

Use separate feature branches such as:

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

### Uncertainty Rule

If Codex is uncertain about requirements, UI behavior, data structure, navigation, package choices, or MVP scope, Codex should ask the user before continuing.

### Status

Accepted

---

## Decision 012: Delay CI/CD Until MVP Core Is Stable

### Decision

CI/CD is not required at the beginning of MVP development.

Each feature branch should first be tested locally using Flutter's built-in testing tools.

Basic CI may be added after the core MVP screens and data loading are implemented.

CD should be added only when preparing for beta testing or public release.

### Reason

The project is still in the early MVP stage. Adding CI/CD too early may create unnecessary complexity.

The first priority is to build and test each function locally, one branch at a time.

Once the core app structure becomes stable, basic CI can help check pull requests before merging into `main`.

### Initial CI Scope

When CI is added, it should stay simple.

Recommended initial checks:

```bash
flutter pub get
flutter analyze
flutter test
```

### CD Scope

CD should be considered later for:

- TestFlight
- Google Play internal testing
- beta release
- public release
- automatic app build distribution

### Status

Accepted

---

## Decision 013: Add Project Safety Rules for Codex Development

### Decision

Additional development rules will be added to guide Codex during MVP implementation.

These rules include:

- scope control
- documentation updates
- file change summaries
- secret management
- package addition control
- data model stability
- UI simplicity
- branch review
- main branch protection

### Reason

The project will be built function by function using separate branches.

Clear development rules help prevent unnecessary features, unstable changes, messy dependencies, accidental secret exposure, and outdated documentation.

These rules also make it easier for the user to review Codex's work safely.

### Status

Accepted
