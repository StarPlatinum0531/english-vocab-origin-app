# QA Checklist

This checklist is for manually testing the MVP of the English Vocabulary Origin App.

## General App Launch

- [ ] The app launches without crashing.
- [ ] The first screen is displayed correctly.
- [ ] The app title is visible.
- [ ] Main buttons are visible.
- [ ] Text is readable on a mobile screen.
- [ ] No debug error message is shown to the user.

## Home Screen

- [ ] The home screen shows the app name.
- [ ] The home screen explains the learning concept briefly.
- [ ] The user can tap the vocabulary study button.
- [ ] The user can tap the quiz button.
- [ ] Navigation from the home screen works correctly.
- [ ] The layout is not crowded.

## Local JSON Data

- [ ] The local JSON file exists.
- [ ] The app can load the local JSON file.
- [ ] All 20 vocabulary entries are loaded.
- [ ] No vocabulary entry is missing required fields.
- [ ] The app handles JSON loading without crashing.
- [ ] The app displays a useful message if data cannot be loaded.

## Vocabulary List Screen

- [ ] The vocabulary list screen opens correctly.
- [ ] All vocabulary words are displayed.
- [ ] Each vocabulary item shows the English word.
- [ ] Each vocabulary item shows the Japanese meaning.
- [ ] Each vocabulary item shows the part of speech.
- [ ] The list scrolls correctly.
- [ ] Tapping a vocabulary item opens the correct detail page.

## Vocabulary Detail Screen

- [ ] The selected word is displayed correctly.
- [ ] IPA is displayed correctly.
- [ ] Part of speech is displayed correctly.
- [ ] Japanese meaning is displayed correctly.
- [ ] Learner level is displayed correctly.
- [ ] TOEIC relevance is displayed correctly.
- [ ] Word origin is displayed correctly.
- [ ] Word parts are displayed correctly.
- [ ] Core image is displayed correctly.
- [ ] Simple Japanese explanation is displayed correctly.
- [ ] Memory story is displayed correctly.
- [ ] Illustration idea is displayed correctly.
- [ ] Example sentence is displayed correctly.
- [ ] Japanese translation is displayed correctly.
- [ ] Synonyms are displayed correctly.
- [ ] Common phrase or collocation is displayed correctly.
- [ ] The user can return to the vocabulary list.
- [ ] Long text does not break the layout.
- [ ] Japanese text is readable.

## Quiz Screen

- [ ] The quiz screen opens correctly.
- [ ] A quiz question is displayed.
- [ ] Multiple-choice options are displayed.
- [ ] The user can select an option.
- [ ] The app checks whether the answer is correct.
- [ ] The app shows immediate feedback.
- [ ] The app shows the correct answer.
- [ ] The app shows a short explanation.
- [ ] The user can continue to the next question.
- [ ] The app does not crash after repeated answers.

## Quiz Result Screen

- [ ] The result screen appears after the quiz.
- [ ] The score is displayed correctly.
- [ ] An encouraging message is displayed.
- [ ] The retry button works.
- [ ] The return home button works.
- [ ] The score resets correctly when retrying.

## Navigation

- [ ] Home to vocabulary list works.
- [ ] Vocabulary list to detail works.
- [ ] Detail back to list works.
- [ ] Home to quiz works.
- [ ] Quiz to result works.
- [ ] Result to home works.
- [ ] Result to retry quiz works.
- [ ] Back navigation does not break the app.

## UI and Readability

- [ ] English words are easy to read.
- [ ] Japanese explanations are easy to read.
- [ ] Buttons are large enough to tap.
- [ ] Spacing is comfortable.
- [ ] Important information is visually clear.
- [ ] The app works on common mobile screen sizes.
- [ ] No text is cut off unexpectedly.

## Offline Behavior

- [ ] The app works without internet connection.
- [ ] Vocabulary data is still available offline.
- [ ] Quiz works offline.
- [ ] No login or network request is required for MVP use.

## Data Quality

- [ ] Each word has a Japanese meaning.
- [ ] Each word has a part of speech.
- [ ] Each word has a word origin explanation.
- [ ] Each word has word parts where applicable.
- [ ] Each word has a core image.
- [ ] Each word has a memory story.
- [ ] Each word has an example sentence.
- [ ] Each word has a mini quiz.
- [ ] Quiz options include the correct answer.
- [ ] Quiz explanation matches the correct answer.

## Error Handling

- [ ] The app does not crash if a field is empty.
- [ ] The app does not crash if JSON loading fails.
- [ ] The app shows fallback text when optional content is missing.
- [ ] The app handles long text safely.
- [ ] The app handles invalid quiz data safely.

## Branch Review Checklist

Before a feature branch is considered complete, confirm:

- [ ] The branch only includes the requested function.
- [ ] No unrelated feature was added.
- [ ] No unnecessary package was added.
- [ ] No secret, token, API key, or password was committed.
- [ ] Relevant tests were added or updated.
- [ ] `flutter test` was run.
- [ ] Manual testing steps were provided.
- [ ] Documentation was updated if needed.
- [ ] Changed files were summarized.
- [ ] Known issues or uncertainties were reported.
- [ ] Recommended next branch was provided.

## MVP Completion Checklist

- [ ] Flutter app runs locally.
- [ ] Local JSON data is included.
- [ ] 20 vocabulary entries are available.
- [ ] Home screen is complete.
- [ ] Vocabulary list screen is complete.
- [ ] Vocabulary detail screen is complete.
- [ ] Quiz screen is complete.
- [ ] Result screen is complete.
- [ ] No backend is required.
- [ ] No login is required.
- [ ] No AI feature is required.
- [ ] Documentation is updated.
