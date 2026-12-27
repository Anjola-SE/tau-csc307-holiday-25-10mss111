import 'package:material_ui/material_ui.dart';

import '../logic/gpa.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _units = TextEditingController();
  final _codeFocus = FocusNode();
  final List<Course> _courses = [];
  Grade _grade = Grade.a;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _code.dispose();
    _units.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(
        Course(
          code: _code.text.trim().toUpperCase(),
          units: int.parse(_units.text.trim()),
          grade: _grade,
        ),
      );
    });
    _code.clear();
    _units.clear();
    _codeFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _GpaCard(courses: _courses),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _code,
                focusNode: _codeFocus,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Course code',
                  hintText: 'CSC307',
                  border: OutlineInputBorder(),
                ),
                validator: validateCourseCode,
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _units,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Credit units',
                        border: OutlineInputBorder(),
                      ),
                      validator: validateCourseUnits,
                      onFieldSubmitted: (_) => _addCourse(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<Grade>(
                      initialValue: _grade,
                      decoration: const InputDecoration(
                        labelText: 'Grade',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final grade in Grade.values)
                          DropdownMenuItem(
                            value: grade,
                            child: Text(grade.label),
                          ),
                      ],
                      onChanged: (grade) => setState(() => _grade = grade!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _addCourse,
                icon: const Icon(Icons.add),
                label: const Text('Add course'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final course in _courses)
          Card(
            key: ObjectKey(course),
            child: ListTile(
              leading: CircleAvatar(child: Text(course.grade.label)),
              title: Text(course.code),
              subtitle: Text(
                '${course.units} ${course.units == 1 ? 'unit' : 'units'}, '
                '${course.qualityPoints} points',
              ),
              trailing: IconButton(
                tooltip: 'Remove ${course.code}',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => setState(() => _courses.remove(course)),
              ),
            ),
          ),
      ],
    );
  }
}

class _GpaCard extends StatelessWidget {
  const _GpaCard({required this.courses});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onContainer = theme.colorScheme.onPrimaryContainer;
    final gpa = calculateGpa(courses);
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'CGPA (out of 5.00)',
              style: theme.textTheme.titleMedium?.copyWith(color: onContainer),
            ),
            Text(
              gpa?.toStringAsFixed(2) ?? '–',
              style: theme.textTheme.displayMedium?.copyWith(
                color: onContainer,
              ),
            ),
            Text(
              courses.isEmpty
                  ? 'Add a course to see your result'
                  : 'Courses: ${courses.length}   '
                        'Units: ${totalUnits(courses)}',
              style: theme.textTheme.bodyMedium?.copyWith(color: onContainer),
            ),
          ],
        ),
      ),
    );
  }
}
