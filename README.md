# Flutter Development Interns Task - Week 1

This project is a basic Flutter app implementing:

- Login UI with `TextFormField` for email and password
- Form validation
- Navigation to a second screen (`HomeScreen`) using `Navigator.push()`

## Features Completed

1. **Basic Flutter Structure**
   - Flutter app entry in `lib/main.dart`
   - `MaterialApp` setup with theme

2. **Basic UI**
   - Login screen with:
     - Email field
     - Password field
     - Login button (modern replacement for deprecated `FlatButton`)
     - "Forgot Password?" text action
   - Uses `Column`, `Row`, and `Container` for layout
   - Responsive width handling for larger/smaller screens

3. **Navigation**
   - Navigates from `LoginScreen` to `HomeScreen` with `Navigator.push()`

4. **Form Validation**
   - Email format validation with regex
   - Password required validation

## How to Run

1. Install Flutter SDK and set it in your PATH.
2. From project root, run:

```bash
flutter pub get
flutter run
```

## Project Structure

```text
flutter_week1_login_app/
  lib/
    main.dart
  pubspec.yaml
  README.md
```

## Notes

- `FlatButton` has been deprecated in newer Flutter versions.
- `TextButton` is used as the recommended replacement.
