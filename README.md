# AI Story Buddy

## Overview

AI Story Buddy is a Flutter application that provides an interactive storytelling experience for children. Users can listen to a narrated story and then complete a short quiz based on the story content. The app focuses on simplicity, smooth animations, and a child-friendly user experience.

---

## Framework Choice

I chose **Flutter** for this project because it enables cross-platform development from a single codebase while maintaining good performance and rich UI capabilities. Flutter's widget system and animation support made it well suited for building an engaging experience with storytelling, transitions, and quiz interactions.

---

## Audio → Quiz Transition

The transition between story playback and the quiz is managed through the text-to-speech completion callback.

When the story narration finishes:

1. The story state changes to `completed`.
2. The quiz state is unlocked.
3. The screen automatically scrolls to reveal a quiz invitation card.
4. The user can then navigate to the dedicated Quiz Screen.

This approach ensures the quiz only becomes available after the story has been fully heard and creates a clear separation between the storytelling and quiz experiences.

---

## Data-Driven Quiz Design

The quiz is implemented using a reusable `QuizModel` containing:

* Question
* List of options
* Correct answer

The UI dynamically generates answer options from the model rather than hardcoding them.

Example:

```dart
QuizModel(
  question: "...",
  options: [...],
  answer: "...",
)
```

Because the options are rendered from a list, the same UI automatically supports different questions and varying numbers of answer choices without requiring any code changes.

---

## Caching Strategy

The current implementation uses local story content and does not require remote audio downloads.

If remote audio were introduced, I would implement caching using local device storage and a cache manager package. The application would:

1. Check whether the audio already exists locally.
2. Play the cached version when available.
3. Download and store the audio only when necessary.

This would reduce network usage, improve loading speed, and provide better offline support.

---

## Audio Loading and Failure Handling

Audio playback is managed through dedicated story states:

* Idle
* Preparing
* Speaking
* Completed
* Error

These states provide user feedback during playback and prevent the interface from appearing unresponsive.

Error handling is implemented using try/catch blocks and TTS callbacks. If playback fails, the user receives a friendly error message instead of the application crashing.

---

## Performance Profiling

Performance was monitored using Flutter DevTools.

### Metrics Observed

* Frame rendering time
* Widget rebuild frequency
* Animation smoothness
* UI responsiveness

### Improvements Made

* Reduced unnecessary widget rebuilds by using Provider for state management.
* Kept animations lightweight using `Transform` and implicit animations.
* Split functionality into reusable widgets to minimize rebuild scope.
* Avoided heavy visual effects and large image assets.

### Results

Before optimization, occasional frame spikes were observed during animations and state changes.

After optimization:

* UI interactions remained smooth.
* Animations consistently rendered within the 16ms frame budget required for 60 FPS.
* The application performed reliably on mid-range Android devices.

---

## Optimizations for Mid-Range Android Devices

Several design choices were made to keep the application lightweight:

* Provider-based state management.
* Minimal dependency usage.
* Lightweight animations.
* Limited asset sizes.
* Reusable widgets to reduce rebuild costs.
* Simple gradients and decorative elements instead of heavy graphics.

These optimizations help maintain responsive performance while keeping memory usage low.

---

## AI Usage and Engineering Judgment

AI tools were used during development for:

* UI/UX brainstorming
* Animation ideas
* State management discussions
* Code review and refinement

### Suggestion I Changed

One suggestion was to display the quiz directly below the story immediately after narration completed.

I decided to modify this approach because children could easily miss newly displayed content below the fold. Instead, I implemented a dedicated Quiz Screen and a clearly visible quiz invitation card, creating a more guided user experience.

### Challenge Encountered

Initially, the "Start Quiz" card remained visible after the user completed the quiz and returned to the story screen.

The issue occurred because quiz visibility depended only on the story completion state.

To resolve this, I introduced dedicated quiz lifecycle states (`quizAvailable`, `quizCompleted`) inside the `QuizProvider`. This allowed quiz visibility and completion status to be managed independently, resulting in a more predictable and user-friendly flow.

---

## Running the Project

```bash
flutter pub get
flutter run
```

Requirements:

* Flutter SDK
* Android Studio or VS Code
* Android Emulator or Physical Device

```
```
