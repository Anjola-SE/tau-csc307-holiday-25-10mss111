import 'package:app1_profile_card/data/student_data.dart';
import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/models/student.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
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
}
