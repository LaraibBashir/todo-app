# Student Records (Flutter CRUD)

**A first Flutter CRUD app: list, add, edit and delete student records.**

The repository is named `todo-app`, but the app manages students. It is a compact example of how Flutter screens pass data to each other without a storage or state-management package.

**Status:** completed learning exercise. Records are held in memory.

**Stack:** Flutter · Dart · no third-party state management

## What it does

- Lists students with name, roll number and date of birth
- Adds a student, and warns if any field is empty
- Edits a student in a form filled with the current values
- Deletes a student

## The idea being practised

```mermaid
sequenceDiagram
    participant L as Students list
    participant F as Add or Edit form
    L->>F: Navigator.push(form)
    Note over F: User fills in the fields
    F-->>L: Navigator.pop(student)
    Note over L: setState() updates the list
```

`Navigator.push` returns a `Future`, so the list screen awaits the form and receives a `Student`. If the user goes back without saving, it receives `null` and changes nothing. Only the list screen modifies the data.

## Setup

**You need:** a recent Flutter SDK; the code uses Dart's dot shorthand (`.fromSeed`), available from Dart 3.10.

```bash
git clone https://github.com/LaraibBashir/todo-app.git
cd todo-app
flutter pub get
flutter run
```

## Known limitations

- Records reset when the app restarts.
- Date of birth is free text, and duplicate roll numbers are allowed.
- Deleting is immediate, with no confirmation.
- `test/widget_test.dart` is Flutter's default counter test. It does not match this app and will fail.

## What came next

The same pattern of returning a result from a screen appears in the later [Expense Tracker](https://github.com/LaraibBashir/expense-tracker), with local storage added.

## Author

**Laraib Bashir**, Software Engineering student, Sir Syed University of Engineering & Technology, Karachi. Built in September and October 2026.
