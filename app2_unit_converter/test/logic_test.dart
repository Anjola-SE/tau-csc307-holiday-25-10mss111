import 'package:app2_unit_converter/logic/gpa.dart';
import 'package:app2_unit_converter/logic/unit_converter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('converts temperature, length and weight', () {
    expect(convert(100, Unit.celsius, Unit.fahrenheit), closeTo(212, 1e-9));
    expect(convert(-40, Unit.fahrenheit, Unit.celsius), closeTo(-40, 1e-9));
    expect(convert(0, Unit.celsius, Unit.kelvin), closeTo(273.15, 1e-9));
    expect(convert(1, Unit.metre, Unit.foot), closeTo(3.28084, 1e-5));
    expect(convert(2.5, Unit.metre, Unit.centimetre), closeTo(250, 1e-9));
    expect(convert(1, Unit.kilogram, Unit.pound), closeTo(2.20462, 1e-5));
  });

  test('rejects bad amounts', () {
    expect(validateAmount('', Unit.metre), isNotNull);
    expect(validateAmount('abc', Unit.metre), isNotNull);
    expect(validateAmount('NaN', Unit.metre), isNotNull);
    expect(validateAmount('-1', Unit.metre), isNotNull);
    expect(validateAmount('-1', Unit.kilogram), isNotNull);
    expect(validateAmount('-300', Unit.celsius), isNotNull);
    expect(validateAmount('-1', Unit.kelvin), isNotNull);
  });

  test('accepts good amounts', () {
    expect(validateAmount('-40', Unit.celsius), isNull);
    expect(validateAmount('0', Unit.kelvin), isNull);
    expect(validateAmount('-459.67', Unit.fahrenheit), isNull);
    expect(validateAmount(' 2.5 ', Unit.metre), isNull);
  });

  test('formats results cleanly', () {
    expect(formatResult(convert(32, Unit.fahrenheit, Unit.celsius)), '0');
    expect(formatResult(212.00000000000003), '212');
    expect(formatResult(3.280839895), '3.28084');
    expect(formatResult(100), '100');
    expect(formatResult(1234567), '1234567');
  });

  test('weights the GPA by units', () {
    const courses = [
      Course(code: 'CSC307', units: 3, grade: Grade.a),
      Course(code: 'MTH301', units: 2, grade: Grade.c),
      Course(code: 'GST301', units: 1, grade: Grade.f),
    ];
    expect(calculateGpa(courses), closeTo(21 / 6, 1e-9));
    expect(calculateGpa(const []), isNull);
  });

  test('validates course units', () {
    for (final bad in ['', '-3', '0', '2.5', 'x', '13']) {
      expect(validateCourseUnits(bad), isNotNull, reason: bad);
    }
    expect(validateCourseUnits('3'), isNull);
  });
}
