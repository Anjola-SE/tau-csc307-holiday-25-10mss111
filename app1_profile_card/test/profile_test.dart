import 'package:app1_profile_card/data/student_data.dart';
import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/models/student.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('initials use the first two names', () {
    Student named(String name) => Student(
      fullName: name,
      matricNumber: '',
      department: '',
      level: '',
      bio: '',
      email: '',
      phone: '',
      github: '',
    );
    expect(named('Ada Obi Bello').initials, 'AO');
    expect(named('  ada ').initials, 'A');
    expect(named('').initials, '');
  });

  testWidgets('shows every profile field', (tester) async {
    await tester.pumpWidget(const ProfileApp());
    for (final value in [
      student.fullName,
      student.matricNumber,
      student.department,
      student.level,
      student.bio,
      student.email,
      student.phone,
      '@${student.github}',
    ]) {
      expect(find.text(value), findsOneWidget);
    }
  });

  testWidgets('switch toggles dark mode', (tester) async {
    await tester.pumpWidget(const ProfileApp());
    Brightness current() =>
        Theme.of(tester.element(find.byType(Scaffold))).brightness;

    expect(current(), Brightness.light);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(current(), Brightness.dark);
  });

  testWidgets('fits a small phone and a wide window', (tester) async {
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    for (final size in const [Size(320, 568), Size(1200, 800)]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(const ProfileApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('bio can be edited and is kept after a restart', (tester) async {
    await tester.pumpWidget(const ProfileApp());
    await tester.ensureVisible(find.text('Add to bio'));
    await tester.tap(find.text('Add to bio'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'I build mobile apps.');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('I build mobile apps.'), findsOneWidget);

    // Drops the old state first, as closing the app would.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const ProfileApp());
    await tester.pumpAndSettle();
    expect(find.text('I build mobile apps.'), findsOneWidget);
  });

  testWidgets('cancelling keeps the old bio', (tester) async {
    await tester.pumpWidget(const ProfileApp());
    await tester.ensureVisible(find.text('Add to bio'));
    await tester.tap(find.text('Add to bio'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Not this');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text(student.bio), findsOneWidget);
  });

  testWidgets('level can be corrected but the matric number is locked', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2700);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const ProfileApp());
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();

    final matric = tester.widget<TextFormField>(
      find.widgetWithText(TextFormField, 'Matric number'),
    );
    expect(matric.enabled, isFalse);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full name'),
      'Ada Obi',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'GitHub username'),
      '@adaobi',
    );
    await tester.tap(find.text('300 Level'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('400 Level').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const ProfileApp());
    await tester.pumpAndSettle();
    expect(find.text('Ada Obi'), findsOneWidget);
    expect(find.text('400 Level'), findsOneWidget);
    expect(find.text('@adaobi'), findsOneWidget);
    expect(find.text(student.matricNumber), findsOneWidget);
  });

  testWidgets('edit form rejects bad details', (tester) async {
    tester.view.physicalSize = const Size(1080, 2700);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const ProfileApp());
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Full name'), '');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'not an email',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your full name'), findsOneWidget);
    expect(find.text('Enter a valid email'), findsOneWidget);
  });
}
