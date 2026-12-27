import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../widgets/about_section.dart';
import '../widgets/id_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.student,
    required this.isDark,
    required this.onDarkChanged,
  });

  final Student student;
  final bool isDark;
  final ValueChanged<bool> onDarkChanged;

  /// At this width the card and the details sit side by side.
  static const _wideLayout = 720.0;

  @override
  Widget build(BuildContext context) {
    final card = IdCard(student: student);
    final about = AboutSection(student: student);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My profile'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          const SizedBox(width: 8),
          Semantics(
            label: 'Dark mode',
            child: Switch(value: isDark, onChanged: onDarkChanged),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: constraints.maxWidth >= _wideLayout
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: card),
                          const SizedBox(width: 16),
                          Expanded(child: about),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [card, const SizedBox(height: 8), about],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
