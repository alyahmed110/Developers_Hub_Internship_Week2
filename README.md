# Flutter Development Interns Task - Week 2

This project demonstrates basic state management and local persistent storage in Flutter.

## Learning Objectives Covered

- State management using `setState`
- Local data persistence using `SharedPreferences`
- Basic CRUD behavior in a to-do list using `ListView`

## Features

### 1) Counter App (`setState`)
- Increase counter value
- Decrease counter value
- UI updates instantly using `setState`

### 2) Persistent Counter (`SharedPreferences`)
- Counter value is saved after every change
- Value is restored when app restarts

### 3) To-Do List App (`ListView` + storage)
- Add new tasks
- Display tasks in `ListView.builder`
- Delete tasks
- Tasks are saved locally and restored on restart

## Tech Used

- Flutter
- `shared_preferences` package

## How to Run

1. Open terminal in project root.
2. Run:

```bash
flutter pub get
flutter run
```

## File Structure

```text
flutter_week1_login_app/
  lib/
    main.dart
  pubspec.yaml
  README.md
```

## Notes

- This app uses a tab layout:
  - `Counter` tab for state and persistence demo
  - `To-Do List` tab for list + local storage demo
