# TAU CSC307 Holiday Project

- **Full name:** OLAGODO Anjolaoluwa Boluwatife
- **Matric number:** YOUR MATRIC NUMBER
- **Flutter version:** 3.50.4 (stable), Dart 3.14.4

Two separate Flutter apps. To run one, open its folder and use:

```bash
flutter pub get
flutter run
```

The apps need Flutter 3.47 or later, because Material widgets now come from the
`material_ui` package.

## App 1: Student Digital ID and Profile Card

Profile card with contact tiles and a light/dark switch. Tap a contact to copy it.
Students can edit their bio and details, which are saved on the device. The matric
number is locked.
The starting details are in `app1_profile_card/lib/data/student_data.dart`.

|Light|Dark|Edit profile|Add to bio|
|---|---|---|---|
|<img src="app1_profile_card/screenshots/light.png" width="240" alt="light">|<img src="app1_profile_card/screenshots/dark.png" width="240" alt="dark">|<img src="app1_profile_card/screenshots/edit_profile.png" width="240" alt="edit profile">|<img src="app1_profile_card/screenshots/edit_bio.png" width="240" alt="add to bio">|

## App 2: Smart Unit and CGPA Calculator

Live conversion of temperature, length and weight, plus a CGPA calculator on the
5-point scale (A = 5 to F = 0). Invalid input shows an error message.

|Converter|Cgpa|
|---|---|
|<img src="app2_unit_converter/screenshots/converter.png" width="240" alt="converter">|<img src="app2_unit_converter/screenshots/cgpa.png" width="240" alt="cgpa">|
