/// Grades on the 5-point scale used by Nigerian universities.
enum Grade {
  a('A', 5),
  b('B', 4),
  c('C', 3),
  d('D', 2),
  e('E', 1),
  f('F', 0);

  const Grade(this.label, this.points);
  final String label;
  final int points;
}

class Course {
  const Course({required this.code, required this.units, required this.grade});

  final String code;
  final int units;
  final Grade grade;

  int get qualityPoints => units * grade.points;
}

int totalUnits(Iterable<Course> courses) =>
    courses.fold(0, (sum, course) => sum + course.units);

/// Total quality points divided by total units, or null with no courses.
double? calculateGpa(Iterable<Course> courses) {
  final units = totalUnits(courses);
  if (units == 0) return null;
  final points = courses.fold(0, (sum, course) => sum + course.qualityPoints);
  return points / units;
}

const maxCourseUnits = 12;

String? validateCourseCode(String? input) =>
    (input ?? '').trim().isEmpty ? 'Enter a course' : null;

String? validateCourseUnits(String? input) {
  final text = (input ?? '').trim();
  if (text.isEmpty) return 'Enter units';
  final units = int.tryParse(text);
  if (units == null) return 'Whole number only';
  if (units < 1 || units > maxCourseUnits) return 'Use 1 to $maxCourseUnits';
  return null;
}
