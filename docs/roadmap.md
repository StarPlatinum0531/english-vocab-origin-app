# Roadmap

This roadmap describes the planned development stages for the English Vocabulary Origin App.

## Phase 0: Product Definition

### Goal

Define the app concept, MVP scope, target users, and technical direction.

### Tasks

- Define app idea.
- Define target users.
- Define MVP learning method.
- Decide mobile framework.
- Decide initial data approach.
- Prepare GitHub documentation.
- Prepare initial vocabulary template.
- Prepare first 20 vocabulary words.

### Status

In progress

---

## Phase 1: MVP Documentation

### Goal

Create GitHub-ready documentation so Codex can build the app correctly.

### Required Documents

- README.md
- AGENTS.md
- docs/product-requirements.md
- docs/decision-log.md
- docs/user-stories.md
- docs/qa-checklist.md
- docs/roadmap.md
- docs/data-model.md
- data/vocab_sample.json

### Completion Criteria

- Documents clearly describe the MVP.
- Codex can understand what to build.
- Product decisions are recorded.
- Data fields are defined.
- Initial sample data is available.

### Status

In progress

---

## Phase 2: Flutter Project Setup

### Goal

Create the initial Flutter project structure.

### Tasks

- Create Flutter project.
- Set up folder structure.
- Add local asset configuration.
- Add local JSON file.
- Create basic app theme.
- Create initial navigation.

### Completion Criteria

- Flutter project runs locally.
- App opens on a mobile simulator or device.
- Local JSON asset is included.
- Basic navigation structure exists.

### Status

Not started

---

## Phase 3: Vocabulary Data Model

### Goal

Create the vocabulary data model and local data loading logic.

### Tasks

- Define VocabularyEntry model.
- Define WordPart model.
- Define MiniQuiz model.
- Implement JSON parsing.
- Implement vocabulary repository.
- Load vocabulary entries from local JSON.

### Completion Criteria

- App can load all vocabulary entries.
- Data model matches JSON structure.
- Missing optional fields do not crash the app.

### Status

Not started

---

## Phase 4: Core MVP Screens

### Goal

Build the main user-facing screens.

### Screens

- Home screen
- Vocabulary list screen
- Vocabulary detail screen
- Quiz screen
- Quiz result screen

### Tasks

- Build home screen UI.
- Build vocabulary list UI.
- Build vocabulary detail UI.
- Build quiz UI.
- Build result UI.
- Connect navigation between screens.

### Completion Criteria

- User can start from home screen.
- User can browse vocabulary.
- User can open detail pages.
- User can take a quiz.
- User can see quiz result.

### Status

Not started

### Current Branch Progress

- The vocabulary detail screen is implemented on `feature/vocabulary-detail`.
- Vocabulary list items open the selected word's detail screen.
- The `require` screen includes the selected Word Workshop illustration and
  learning layout.
- The Mini Quiz button is present, while quiz behavior remains scoped to the
  later quiz feature branch.

---

## Phase 5: MVP QA and Polish

### Goal

Test and polish the MVP before considering future features.

### Tasks

- Run manual QA checklist.
- Fix navigation issues.
- Fix layout issues.
- Fix JSON data issues.
- Improve readability.
- Confirm offline behavior.
- Confirm all 20 words display correctly.

### Completion Criteria

- All MVP QA checklist items pass.
- App works without internet.
- No major UI issue remains.
- No major crash issue remains.

### Status

Not started

---

## Phase 6: Content Expansion

### Goal

Expand vocabulary content beyond the first 20 words.

### Possible Tasks

- Add more TOEIC vocabulary.
- Add categories.
- Add difficulty levels.
- Add review tags.
- Add more example sentences.
- Add more quiz questions.

### Completion Criteria

- More vocabulary can be added without changing app logic.
- JSON structure remains maintainable.
- The app can handle a larger word list.

### Status

Future

---

## Phase 7: Learning Experience Improvement

### Goal

Improve the app as a learning product.

### Possible Features

- Favorites
- Search
- Filter by level
- Filter by TOEIC relevance
- Review history
- Difficult word list
- Simple spaced repetition
- Daily study goal

### Completion Criteria

- Users can personalize study.
- Users can review weak words.
- Users can study more efficiently.

### Status

Future

---

## Phase 8: AI Feature Exploration

### Goal

Explore AI-powered learning features.

### Possible Features

- AI-generated memory stories
- AI-generated illustration prompts
- AI-generated quiz questions
- AI-generated example sentences
- Personalized explanation by level
- Chat-style vocabulary tutor

### Possible Technologies

- Firebase AI Logic / Gemini
- Custom backend API
- OpenAI API
- Other LLM services

### Completion Criteria

- AI features improve learning experience.
- AI output quality is controlled.
- Cost and safety are considered.
- User data privacy is considered.

### Status

Future

---

## Phase 9: Backend and Cloud Sync

### Goal

Add backend features if needed.

### Possible Features

- User account
- Cloud vocabulary database
- Progress sync
- Favorite sync
- Cross-device learning history
- Admin vocabulary management

### Possible Technologies

- Firebase Authentication
- Firestore
- Cloud Functions
- Custom backend API

### Completion Criteria

- User progress can be saved.
- Data can sync across devices.
- App remains stable and secure.

### Status

Future

---

## Phase 10: Public Release Preparation

### Goal

Prepare the app for public users.

### Tasks

- Final QA
- App icon
- Store screenshots
- Privacy policy
- Terms of use
- App Store preparation
- Google Play preparation
- Performance check
- Crash check

### Completion Criteria

- App is stable.
- Store assets are ready.
- Legal documents are ready.
- App can be submitted for review.

### Status

Future
