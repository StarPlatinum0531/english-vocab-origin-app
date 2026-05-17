# User Stories

This document describes user stories for the English Vocabulary Origin App.

## User Persona

### Primary User

A Japanese learner of English who wants to memorize vocabulary more effectively.

The user may be:

- preparing for TOEIC
- studying business English
- learning English for school
- learning English for work
- frustrated with simple translation-based memorization

## Epic 1: Start Learning

### Story 1.1: Open the App

As a learner, I want to open the app and immediately understand what it helps me do, so that I can start studying without confusion.

#### Acceptance Criteria

- The home screen shows the app name.
- The home screen explains the learning method briefly.
- The home screen has a button to start studying vocabulary.
- The home screen has a button to start a quiz.

---

### Story 1.2: Choose Vocabulary Study

As a learner, I want to choose vocabulary study from the home screen, so that I can browse words and learn them one by one.

#### Acceptance Criteria

- The user can tap a study button.
- The app navigates to the vocabulary list.
- The vocabulary list loads local JSON data.

---

## Epic 2: Browse Vocabulary

### Story 2.1: View Vocabulary List

As a learner, I want to see a list of English words, so that I can choose which word to study.

#### Acceptance Criteria

- The vocabulary list displays all available words.
- Each item shows the English word.
- Each item shows the Japanese meaning.
- Each item shows the part of speech.
- The list is readable on mobile.

---

### Story 2.2: Open Vocabulary Detail

As a learner, I want to tap a word and open its detail page, so that I can study the word deeply.

#### Acceptance Criteria

- Tapping a vocabulary item opens the detail screen.
- The detail screen shows the selected word.
- The correct vocabulary entry is displayed.

---

## Epic 3: Learn a Word

### Story 3.1: Check Basic Meaning

As a learner, I want to see the Japanese meaning and part of speech, so that I can quickly understand the basic meaning of the word.

#### Acceptance Criteria

- The detail screen shows the Japanese meaning.
- The detail screen shows the part of speech.
- The detail screen shows IPA pronunciation.

---

### Story 3.2: Learn Word Origin

As a learner, I want to read the word origin, so that I can understand where the word comes from.

#### Acceptance Criteria

- The detail screen shows the word origin.
- The explanation is simple enough for Japanese learners.
- The text is not too long.

---

### Story 3.3: Learn Word Parts

As a learner, I want to see word parts such as prefix, root, and suffix, so that I can understand how the word is built.

#### Acceptance Criteria

- The detail screen shows word parts.
- Each word part has a short meaning.
- Word parts are visually easy to read.

---

### Story 3.4: Remember with Image

As a learner, I want to see a core image and memory story, so that I can remember the word more easily.

#### Acceptance Criteria

- The detail screen shows a core image explanation.
- The detail screen shows a memory story.
- The memory story connects the word meaning with a visual image.

---

### Story 3.5: Learn Usage

As a learner, I want to see an example sentence and Japanese translation, so that I can understand how the word is used.

#### Acceptance Criteria

- The detail screen shows an English example sentence.
- The detail screen shows a Japanese translation.
- The sentence is practical and beginner-friendly.

---

## Epic 4: Take Quiz

### Story 4.1: Start Quiz

As a learner, I want to start a quiz, so that I can check whether I remember the vocabulary.

#### Acceptance Criteria

- The user can start a quiz from the home screen.
- The quiz screen displays a question.
- The quiz uses local vocabulary data.

---

### Story 4.2: Answer Quiz Question

As a learner, I want to select an answer from multiple choices, so that I can test my understanding.

#### Acceptance Criteria

- The quiz shows multiple answer options.
- The user can tap one option.
- The selected answer is checked.

---

### Story 4.3: Receive Feedback

As a learner, I want to know whether my answer is correct, so that I can learn from mistakes.

#### Acceptance Criteria

- The app shows whether the answer is correct or incorrect.
- The app shows the correct answer.
- The app shows a short explanation.

---

### Story 4.4: See Quiz Result

As a learner, I want to see my quiz result, so that I can understand my performance.

#### Acceptance Criteria

- The result screen shows the score.
- The result screen shows an encouraging message.
- The user can retry the quiz.
- The user can return to the home screen.

---

## Epic 5: Use the App Offline

### Story 5.1: Study Without Internet

As a learner, I want to study vocabulary without internet access, so that I can use the app anywhere.

#### Acceptance Criteria

- Vocabulary data is loaded locally.
- The app does not require login.
- The app does not require network access for MVP features.

---

## Epic 6: Future AI Features

### Story 6.1: Generate Memory Story with AI

As a learner, I may want AI to generate memory stories in the future, so that each word becomes easier to remember.

#### Acceptance Criteria

- Not required for MVP.
- Future architecture should not block this feature.

---

### Story 6.2: Generate Illustration Ideas with AI

As a learner, I may want AI-generated illustration ideas in the future, so that I can visualize words better.

#### Acceptance Criteria

- Not required for MVP.
- Data model should be flexible enough to support AI-generated content later.

---

### Story 6.3: Personalized Review

As a learner, I may want the app to remember difficult words, so that I can review weak points.

#### Acceptance Criteria

- Not required for MVP.
- Future versions may include progress tracking and spaced repetition.
