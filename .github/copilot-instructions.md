# Copilot Instructions for Calculator Flutter App

## 1) Project Overview
- Single Flutter module in `lib/`.
- `lib/main.dart` sets up `MaterialApp` with `Homepage` (`lib/screens/homePage.dart`).
- Constants in `lib/const/buttons_Values.dart` control calculator buttons (`Btn.buttonValues`).
- State is managed inside `_HomepageState` via `number1/operator/number2` and `setState`.

## 2) Architecture & UI patterns
- One screen (Statful widget) handles output + button grid.
- Output text is built as `"$number1$operator$number2"` and uses `Expanded` + `SingleChildScrollView` to avoid overflow.
- Buttons are rendered with `Wrap` and dynamic width; `0` is half width, others are quarter width.
- Button style via helper `buttonColor(value)` with operator and action color rending.

## 3) State / handler conventions
- `onBtnTap(value)` currently appends `value` to all three state strings; update this logic when adding real calc semantics.
- Only one event path: tap -> `onBtnTap` -> `setState`.
- Keep business logic near UI for this small app; do not add packages unless requiring separation.

## 4) Build/test workflow
- Standard flutter commands apply:
  - `flutter pub get`
  - `flutter run` (device/emulator)
  - `flutter test` (tests in `test/`)
  - `flutter analyze`
- `pubspec.yaml` has no extra plugin dependencies beyond Flutter SDK.

## 5) Naming/conventions in this repo
- file for constants uses snake-case with uppercase class `Btn` in `lib/const/buttons_Values.dart`.
- `// ignore: file_names` used to bypass lints for non-standard filename casing.
- Keep references to `Btn.*` token names consistent in UI logic.

## 6) Extension points / where to add features
- Add calculator logic in `homepage.dart` (command routing in `onBtnTap`) and optionally normalize to new service class if complex.
- Add unit tests for arithmetic flow in `test/widget_test.dart` or new dart tests.

## 7) Best next steps for agent edits
- Update button handling to parse operations and compute result at '='.
- Respect current UI responsiveness logic (`screensize` and `Wrap`).
- Keep minimal dependency usage; the app is intentionally tiny.

> Feedback request: please scan for any missing domain knowledge (e.g., testing patterns, platform-specific run commands, or expected UI behavior) and I’ll refine immediately.