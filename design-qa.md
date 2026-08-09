# Vocabulary Detail Design QA

## Comparison Target

- Source visual truth: `/Users/liuyang/.codex/generated_images/019fe5f0-2f7f-7291-b7f7-31b8fce54143/exec-dcecd86f-9e18-470b-98e7-a3e208f48a93.png`
- Final implementation screenshot: `design-qa-assets/implementation-v3.png`
- Full-view comparison: `design-qa-assets/comparison-v3.png`
- State: the `require` vocabulary detail screen at the top of its scroll view.
- Source dimensions: 853 × 1851 pixels, representing a 390 × 844 app-content target at approximately 2.19× density.
- Implementation dimensions: 1206 × 2622 pixels from an iPhone 17 simulator, representing 402 × 874 CSS points at 3× density.
- Density normalization: the source was resized to 1206 pixels wide for the combined comparison. The implementation retains native iOS status chrome, as required by the mobile runtime; the selected source intentionally omitted system chrome.

## Final Findings

No actionable P0, P1, or P2 differences remain.

- Fonts and typography: Flutter's native sans-serif and Japanese fallback fonts preserve the source hierarchy, weight contrast, and readable Japanese glyphs. The display word, IPA, part-of-speech chip, section labels, and body copy remain distinct without truncation.
- Spacing and layout rhythm: the final pass uses the source's narrow page margins, compact word header, one bordered workbook surface, ordered word equation, illustration, story, explanation, usage, related content, and quiz action. Native iOS system chrome reduces the initial app-owned height, so the quiz action follows after a short natural scroll rather than being clipped.
- Colors and visual tokens: the warm cream base, deep teal text and actions, pale mint learning surfaces, coral part-of-speech/common-phrase accents, and light paper border match the selected direction.
- Image quality and asset fidelity: the teacher, checklist, magnifying glass, textbook, backpack, and classroom environment are present as a dedicated raster asset with the selected editorial line-art treatment. The image is sharp at its rendered size and uses a suitable landscape crop.
- Copy and content: the visible English and Japanese learning copy matches the selected `require` concept. The current starter JSON drives the word, IPA, Japanese meaning, origin, word parts, and example. Detail-only memory content supplements `require` without changing the existing JSON contract.
- Icons and affordances: Material icons use one coherent family, the back control is a standard mobile affordance, list rows are tappable, and the Mini Quiz control provides immediate feedback while the full quiz remains outside this branch.
- Accessibility and responsiveness: interactive controls use practical mobile tap targets, text wraps without overflow, contrast is strong, the page scrolls, and content is constrained for wider displays.

## Comparison History

### Pass 1 — blocked

- Evidence: `design-qa-assets/implementation-v1.png`
- P2: the content outside the illustration was too vertically spacious and appeared outside the initial viewport much earlier than in the source.
- P2: the workbook border ended after the memory story instead of grouping the full learning sequence.
- Fixes: reduced the header and section type scale, tightened vertical gaps, shortened the origin line, compacted the memory-story treatment, and moved the explanation, example, related content, and quiz action inside the single workbook surface.

### Pass 2 — passed

- Evidence: `design-qa-assets/implementation-v3.png` and `design-qa-assets/comparison-v3.png`.
- The earlier hierarchy and density findings are resolved. The remaining status-bar and viewport-height differences are expected native mobile-runtime differences, not app-owned design drift.

## Primary Interactions Verified

- Vocabulary list → selected vocabulary detail navigation.
- Detail back button → vocabulary list.
- Mini Quiz button → immediate in-app feedback for this branch's placeholder state.
- No Flutter runtime errors were observed during the simulator pass.

## Follow-up Polish

- P3: the source uses a notched workshop ribbon, a coral hand-drawn underline, and dotted separators. The implementation intentionally uses native rounded labels and standard dividers to keep the MVP maintainable and avoid bespoke decorative drawing code.
- P3: future rich vocabulary JSON can replace the `require`-specific supplementary copy when the dedicated full data-model branch is implemented.

final result: passed
