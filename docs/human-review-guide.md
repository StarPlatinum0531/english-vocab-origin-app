# Human Review Guide

This guide helps non-engineers review the English Vocabulary Origin App documentation and Codex output.

You do not need to understand programming deeply to use this guide.

The goal is to help you check whether Codex is following the project plan, staying within MVP scope, and making changes that are easy to review.

## Purpose of This Guide

Use this guide when:

- reviewing project documents
- reviewing Codex branch summaries
- checking whether a feature branch is complete
- deciding whether a branch is safe to merge
- confirming that Codex did not add unnecessary features

## Project Summary in Simple Words

This project is a mobile app for Japanese learners of English.

The app helps users memorize English words through:

- word origins
- word parts
- simple Japanese explanations
- memory stories
- example sentences
- mini quizzes

The first version is an MVP.

MVP means the smallest useful version of the app.

The MVP should be simple and should not include advanced features yet.

## MVP Scope

The MVP should include:

- Home screen
- Vocabulary list screen
- Vocabulary detail screen
- Quiz screen
- Quiz result screen
- Local JSON vocabulary data
- First 20 vocabulary words

## MVP Should Not Include Yet

The MVP should not include:

- login
- user registration
- backend
- cloud sync
- Firebase
- Gemini
- AI generation
- payment
- subscription
- push notifications
- complex spaced repetition
- social sharing
- admin dashboard

If Codex adds any of these without being asked, that is a warning sign.

## Main Documents and What They Mean

### README.md

This is the project overview.

Check whether it clearly explains:

- what the app is
- who the app is for
- what the MVP includes
- what the MVP does not include
- what technology is used

### AGENTS.md

This is the instruction file for Codex or any AI coding agent.

Check whether Codex follows these rules:

- build one function at a time
- use a separate branch for each major function
- ask questions when uncertain
- avoid unnecessary features
- test each branch
- summarize changed files
- keep the MVP simple

### docs/product-requirements.md

This explains what the product should do.

Check whether the feature being built matches the product requirements.

### docs/decision-log.md

This records important decisions.

Check whether Codex follows already accepted decisions, such as:

- use Flutter
- use local JSON first
- do not build backend in MVP
- add AI features later
- build one function per branch

### docs/user-stories.md

This explains the app from the user's point of view.

Check whether each feature helps the learner do something useful.

### docs/qa-checklist.md

This is the manual testing checklist.

Use it to check whether the app works as expected.

### docs/roadmap.md

This shows the development phases.

Check whether Codex is working on the correct phase and not jumping ahead.

### docs/data-model.md

This explains the vocabulary data structure.

You do not need to understand all technical details.

Main things to check:

- each word has meaning, pronunciation, origin, memory story, and quiz
- field names are not changed casually
- JSON structure stays consistent

### data/vocab_sample.json

This is the first sample vocabulary data.

Check whether it includes 20 vocabulary words and whether the content looks reasonable for Japanese learners.

## How to Review a Codex Branch

When Codex finishes a branch, it should provide a summary.

Use the checklist below.

## Branch Review Checklist

Before accepting a branch, confirm:

- [ ] The branch name matches the function.
- [ ] The branch only includes the requested function.
- [ ] Codex did not add unrelated features.
- [ ] Codex did not add backend, login, Firebase, AI, or payment features.
- [ ] Codex listed the changed files.
- [ ] Codex explained why each important file was changed.
- [ ] Codex provided test commands.
- [ ] Codex provided manual testing steps.
- [ ] Codex reported assumptions.
- [ ] Codex reported remaining questions or known issues.
- [ ] Codex recommended the next branch.

## Example of a Good Branch Summary

A good Codex branch summary should look like this:

```text
Branch: feature/vocabulary-model

What was built:
- Added VocabularyEntry model.
- Added WordPart model.
- Added MiniQuiz model.
- Added JSON parsing logic.

Files changed:
- lib/models/vocabulary_entry.dart
- test/models/vocabulary_entry_test.dart

How to test:
- Run flutter test
- Confirm all model parsing tests pass

Manual test:
- Not required yet because this branch only adds data model logic.

Assumptions:
- The JSON field names follow docs/data-model.md.

Not built:
- No UI screens
- No quiz screen
- No backend
- No AI features

Next recommended branch:
- feature/vocabulary-repository
```

## Warning Signs

Be careful if Codex:

- changes many unrelated files
- adds features you did not ask for
- adds a package without explaining why
- changes the vocabulary data structure without asking
- says "I assumed" after already implementing something unclear
- skips tests
- does not explain how to test the branch
- changes documentation but does not explain why
- adds backend, login, Firebase, AI, or payment features during MVP
- makes the solution much more complex than needed

## Simple Questions to Ask When Reviewing

When reviewing any Codex output, ask:

1. Did Codex build only what I asked for?
2. Can I understand what changed?
3. Can I test it locally?
4. Did Codex avoid unnecessary complexity?
5. Did Codex follow the MVP scope?
6. Did Codex ask questions when something was unclear?
7. Is the next step clear?

## Human-Friendly Verification by Feature

### Project Setup

Check:

- Flutter project exists.
- App can run.
- No extra feature was added.
- Folder structure is easy to understand.

### Local JSON Data

Check:

- Vocabulary data file exists.
- Data has 20 words.
- JSON loading is prepared.
- No backend was added.

### Vocabulary Model

Check:

- The model matches `docs/data-model.md`.
- No field names were changed without explanation.
- Tests were added for JSON parsing.

### Home Screen

Check:

- The screen is simple.
- The app title is visible.
- There is a button to study vocabulary.
- There is a button to start quiz.

### Vocabulary List Screen

Check:

- Words are displayed.
- Japanese meanings are displayed.
- The screen is readable.

### Vocabulary Detail Screen

Check:

- Word details are displayed clearly.
- Japanese explanation is readable.
- Memory story and example sentence are shown.

### Quiz Screen

Check:

- Question is displayed.
- Answer options are displayed.
- User can choose an answer.
- Feedback is shown.

### Quiz Result Screen

Check:

- Score is displayed.
- User can retry.
- User can return home.

## Merge Decision Guide

It is probably safe to merge if:

- the branch only does what it says
- tests pass
- manual testing works
- documentation is updated if needed
- no unnecessary feature was added
- no major uncertainty remains

Do not merge yet if:

- Codex added unrelated features
- tests fail
- the app does not run
- the changed files are unclear
- Codex changed the data model without asking
- you do not understand what was changed

## Final Rule

When in doubt, ask Codex to explain before merging.

A good branch should be easy to understand, easy to test, and clearly connected to the requested function.
