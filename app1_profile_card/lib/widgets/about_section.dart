import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/student.dart';

/// Bio and contact details. Tapping a contact copies it.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About me', style: text.titleMedium),
                const SizedBox(height: 8),
                Text(student.bio, style: text.bodyLarge),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _ContactTile(
                icon: Icons.email_outlined,
                label: 'Email',
                value: student.email,
              ),
              _ContactTile(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: student.phone,
              ),
              _ContactTile(
                icon: Icons.code,
                label: 'GitHub',
                value: '@${student.github}',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: value));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$label copied')));
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(value),
      subtitle: Text(label),
      trailing: const Icon(Icons.copy, size: 18),
      onTap: () => _copy(context),
    );
  }
}
