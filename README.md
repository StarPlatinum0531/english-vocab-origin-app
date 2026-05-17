# English Vocabulary Origin App

A mobile app for Japanese learners of English to memorize vocabulary through word origins, word parts, visual memory stories, and quizzes.

## Project Overview

This app helps Japanese English learners understand and remember English words by showing:

- the origin of each word
- word parts such as prefixes, roots, and suffixes
- simple Japanese explanations
- visual memory stories
- example sentences
- mini quizzes

The MVP focuses on basic practical English vocabulary, especially words useful for TOEIC beginner to intermediate learners.

## Target Users

The first target users are Japanese learners who:

- want to improve English vocabulary
- often memorize words only through Japanese translation
- struggle to remember abstract English words
- are preparing for TOEIC or basic business English
- prefer simple explanations in Japanese

## MVP Concept

The MVP is a local-first mobile app.

Users can:

- browse vocabulary cards
- study word origins and word parts
- read simple Japanese explanations
- view memory stories and illustration ideas
- take mini quizzes
- review vocabulary entries

## Core Learning Method

Each vocabulary entry explains the word through:

1. Meaning
2. Word origin
3. Word parts
4. Core image
5. Simple Japanese explanation
6. Memory story
7. Example sentence
8. Mini quiz

The goal is not only memorization, but also understanding how the word is built and why it means what it means.

## Tech Stack

### MVP

- Framework: Flutter
- Data source: Local JSON
- Platform: Mobile first
- Backend: Not required for MVP

### Future Expansion

Possible future features may use:

- Firebase
- Firebase AI Logic / Gemini
- Custom backend API
- User accounts
- Personalized vocabulary review
- AI-generated illustrations
- AI-generated quizzes

## Initial Data

The MVP starts with 20 sample vocabulary entries:

- require
- provide
- improve
- reduce
- increase
- maintain
- support
- available
- benefit
- estimate
- arrange
- confirm
- notice
- purchase
- deliver
- include
- apply
- process
- source
- evidence

## Repository Structure

```text
english-vocab-origin-app/
├── README.md
├── AGENTS.md
├── docs/
│   ├── product-requirements.md
│   ├── decision-log.md
│   ├── user-stories.md
│   ├── qa-checklist.md
│   ├── roadmap.md
│   └── data-model.md
├── data/
│   └── vocab_sample.json
└── app/
    └── Flutter application files
```

## Development Approach

This repository is intended to be built with support from Codex or another AI coding agent.

The documentation should be treated as the source of truth for:

- product scope
- MVP requirements
- data model
- screen behavior
- development priorities
- QA criteria

## MVP Goal

The first successful version should allow a learner to open the app, study vocabulary cards, understand each word through origin-based explanations, and complete a simple quiz flow using local JSON data.

## Non-Goals for MVP

The MVP does not need:

- login
- cloud sync
- payment
- AI generation
- user-generated content
- advanced spaced repetition
- backend API
- admin dashboard

These may be considered after the first stable version is complete.
