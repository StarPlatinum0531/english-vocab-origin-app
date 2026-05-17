# Product Requirements Document

## Product Name

English Vocabulary Origin App

## Product Summary

English Vocabulary Origin App is a mobile app for Japanese learners of English. It helps users memorize vocabulary by understanding word origins, word parts, visual memory images, and example usage.

The first version is an MVP using local JSON data and Flutter.

## Problem

Many Japanese English learners memorize English words only through Japanese translation.

This often causes problems:

- words are forgotten quickly
- abstract words are hard to remember
- learners do not understand how words are formed
- similar words are easily confused
- vocabulary learning feels boring and mechanical

## Solution

The app explains each word through origin-based learning.

Instead of only showing the Japanese translation, each vocabulary card explains:

- where the word comes from
- how the word is built
- what image the learner should associate with it
- how it is used in a sentence
- how to check understanding with a mini quiz

## Target Users

### Primary Target

Japanese learners of English who are studying basic to intermediate vocabulary.

### Example Users

- TOEIC beginner learners
- TOEIC 300–600 level learners
- university students
- working adults studying business English
- learners who struggle with memorization
- learners who prefer Japanese explanations

## User Needs

Users need:

- simple Japanese explanations
- easy-to-understand word origins
- memorable visual stories
- practical example sentences
- short quizzes
- a low-pressure study experience

## MVP Scope

The MVP should include:

1. Home screen
2. Vocabulary list screen
3. Vocabulary detail screen
4. Quiz screen
5. Quiz result or feedback screen
6. Local JSON vocabulary data
7. First 20 vocabulary entries

## MVP Features

### 1. Home Screen

The home screen introduces the app and gives users access to the main study flows.

Required elements:

- app title
- short explanation of the learning method
- start vocabulary study button
- start quiz button

### 2. Vocabulary List

The vocabulary list shows all available words.

Required elements:

- English word
- Japanese meaning
- part of speech
- basic level or TOEIC relevance

### 3. Vocabulary Detail

The vocabulary detail screen shows the full learning content for one word.

Required elements:

- word
- IPA
- part of speech
- Japanese meaning
- learner level
- TOEIC relevance
- word origin
- word parts
- core image
- simple Japanese explanation
- memory story
- illustration idea
- example sentence
- Japanese translation
- synonyms
- common phrase or collocation

### 4. Mini Quiz

The quiz checks whether the user understands the word.

Required elements:

- quiz question
- multiple-choice options
- correct answer
- short explanation
- immediate feedback

### 5. Quiz Result

The result screen gives users simple feedback.

Required elements:

- score
- encouraging message
- retry option
- return home option

## Initial Vocabulary

The MVP should include the following 20 words:

1. require
2. provide
3. improve
4. reduce
5. increase
6. maintain
7. support
8. available
9. benefit
10. estimate
11. arrange
12. confirm
13. notice
14. purchase
15. deliver
16. include
17. apply
18. process
19. source
20. evidence

## Data Source

The MVP should use local JSON.

Reasons:

- simple implementation
- no backend required
- works offline
- easy for Codex to build
- easy to replace with API later

## Functional Requirements

### Vocabulary Loading

The app must load vocabulary data from a local JSON file.

### Vocabulary Browsing

The user must be able to browse the vocabulary list.

### Vocabulary Detail Viewing

The user must be able to tap a word and view the full detail page.

### Quiz Taking

The user must be able to answer multiple-choice quiz questions.

### Quiz Feedback

The user must receive feedback after answering.

## Non-Functional Requirements

The app should be:

- fast
- readable
- stable
- mobile-friendly
- beginner-friendly
- easy to maintain
- easy to extend

## Non-Goals for MVP

The MVP should not include:

- user login
- cloud sync
- backend API
- AI generation
- subscription
- payment
- advanced analytics
- push notifications
- admin dashboard
- complex spaced repetition

## Future Features

Future versions may include:

- AI-generated memory stories
- AI-generated illustrations
- AI-generated quiz questions
- personalized review
- spaced repetition
- user progress tracking
- favorite words
- search and filter
- TOEIC category tags
- Firebase integration
- Gemini integration
- backend API

## Success Criteria

The MVP is successful if:

- users can study all 20 words
- users can understand the learning method quickly
- users can complete a quiz
- the app works without internet
- the app structure can support more vocabulary later
