import 'package:material_ui/material_ui.dart';

import '../models/student.dart';

/// The front of the ID: avatar, name, matric number, department and level.
class IdCard extends StatelessWidget {
  const IdCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final photo = student.photoAsset;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: colors.primary,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            child: Text(
              'Student ID',
              style: text.titleMedium?.copyWith(color: colors.onPrimary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 52,
                  backgroundColor: colors.primaryContainer,
                  foregroundImage: photo == null ? null : AssetImage(photo),
                  child: Text(
                    student.initials,
                    style: text.headlineLarge?.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  student.fullName,
                  textAlign: TextAlign.center,
                  style: text.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                _Detail(label: 'Matric number', value: student.matricNumber),
                const Divider(height: 24),
                _Detail(label: 'Department', value: student.department),
                const Divider(height: 24),
                _Detail(label: 'Level', value: student.level),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
