import 'package:material_ui/material_ui.dart';

import '../data/profile_store.dart';
import '../models/student.dart';
import '../widgets/about_section.dart';
import '../widgets/id_card.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.student,
    required this.isDark,
    required this.onDarkChanged,
  });

  /// The original details. Saved edits are applied on top.
  final Student student;
  final bool isDark;
  final ValueChanged<bool> onDarkChanged;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _store = ProfileStore();
  late Student _student = widget.student;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final saved = await _store.load(widget.student);
    if (mounted) setState(() => _student = saved);
  }

  void _update(Student student) {
    setState(() => _student = student);
    _store.save(student);
  }

  Future<void> _openEditor() async {
    final edited = await Navigator.push(
      context,
      MaterialPageRoute<Student>(
        builder: (_) => EditProfileScreen(student: _student),
      ),
    );
    if (edited != null && mounted) _update(edited);
  }

  /// At this width the card and the details sit side by side.
  static const _wideLayout = 720.0;

  @override
  Widget build(BuildContext context) {
    final card = IdCard(student: _student, onEdit: _openEditor);
    final about = AboutSection(
      student: _student,
      onBioChanged: (bio) => _update(_student.copyWith(bio: bio)),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('My profile'),
        actions: [
          Icon(widget.isDark ? Icons.dark_mode : Icons.light_mode),
          const SizedBox(width: 8),
          Semantics(
            label: 'Dark mode',
            child: Switch(
              value: widget.isDark,
              onChanged: widget.onDarkChanged,
            ),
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
