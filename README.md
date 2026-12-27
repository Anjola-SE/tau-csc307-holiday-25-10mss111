# TAU CSC307 Holiday Project

- **Full name:** YOUR FULL NAME
- **Matric number:** YOUR MATRIC NUMBER
- **Flutter version:** 3.50.4 (stable), Dart 3.14.4

Four separate Flutter apps. To run one, open its folder and use:

```bash
flutter pub get
flutter run
```

The apps need Flutter 3.47 or later, because Material widgets now come from the
`material_ui` package.

## App 1: Student Digital ID and Profile Card

Profile card with contact tiles and a light/dark switch. Tap a contact to copy it.
The details are in `app1_profile_card/lib/data/student_data.dart`.

|Light|Dark|
|---|---|
|<img src="app1_profile_card/screenshots/light.png" width="240" alt="light">|<img src="app1_profile_card/screenshots/dark.png" width="240" alt="dark">|

## App 2: Smart Unit and CGPA Calculator

Live conversion of temperature, length and weight, plus a CGPA calculator on the
5-point scale (A = 5 to F = 0). Invalid input shows an error message.

|Converter|Cgpa|
|---|---|
|<img src="app2_unit_converter/screenshots/converter.png" width="240" alt="converter">|<img src="app2_unit_converter/screenshots/cgpa.png" width="240" alt="cgpa">|

## App 3: Personal Expense and Budget Tracker

Income, expenses and balance, with type and category filters. Swipe a transaction
left to delete it, then tap Undo to restore it. Transactions are kept in memory, so
they clear when the app closes.

|Home|Add transaction|Undo delete|
|---|---|---|
|<img src="app3_expense_tracker/screenshots/home.png" width="240" alt="home">|<img src="app3_expense_tracker/screenshots/add_transaction.png" width="240" alt="add transaction">|<img src="app3_expense_tracker/screenshots/undo_delete.png" width="240" alt="undo delete">|

## App 4: Offline Notes and Task Manager

Create, edit, pin, complete, delete and search notes. Notes are saved on the device
as JSON with `shared_preferences`.

|Notes|Editor|Search|
|---|---|---|
|<img src="app4_notes_app/screenshots/notes.png" width="240" alt="notes">|<img src="app4_notes_app/screenshots/editor.png" width="240" alt="editor">|<img src="app4_notes_app/screenshots/search.png" width="240" alt="search">|
