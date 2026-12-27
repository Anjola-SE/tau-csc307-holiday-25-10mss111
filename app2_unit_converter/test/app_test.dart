import 'package:app2_unit_converter/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('converter updates live and reports errors', (tester) async {
    await tester.pumpWidget(const StudyToolsApp());
    expect(find.text('3.28084 ft'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '10');
    await tester.pump();
    expect(find.text('32.8084 ft'), findsOneWidget);

    await tester.tap(find.byTooltip('Swap units'));
    await tester.pumpAndSettle();
    expect(find.text('3.048 m'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '-');
    await tester.pump();
    expect(find.text('Enter a valid number'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '100');
    await tester.tap(find.text('Temperature'));
    await tester.pumpAndSettle();
    expect(find.text('212 °F'), findsOneWidget);
  });

  testWidgets('adds and removes courses', (tester) async {
    // A tall phone, so the whole list is on screen.
    tester.view.physicalSize = const Size(1080, 2700);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const StudyToolsApp());
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add course'));
    await tester.pump();
    expect(find.text('Enter a course'), findsOneWidget);
    expect(find.text('Enter units'), findsOneWidget);

    Future<void> add(String code, String units) async {
      await tester.enterText(find.byType(TextFormField).at(0), code);
      await tester.enterText(find.byType(TextFormField).at(1), units);
      await tester.tap(find.text('Add course'));
      await tester.pumpAndSettle();
    }

    await add('csc307', '3');
    expect(find.text('5.00'), findsOneWidget);

    await tester.tap(find.text('A').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('C').last);
    await tester.pumpAndSettle();
    await add('mth301', '2');
    expect(find.text('4.20'), findsOneWidget);

    await tester.tap(find.byTooltip('Remove MTH301'));
    await tester.pumpAndSettle();
    expect(find.text('MTH301'), findsNothing);
    expect(find.text('5.00'), findsOneWidget);
  });
}
