import 'package:material_ui/material_ui.dart';

import '../models/student.dart';

/// Pops with the edited [Student], or null when the user goes back.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.student});

  final Student student;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const _levels = [
    '100 Level',
    '200 Level',
    '300 Level',
    '400 Level',
    '500 Level',
  ];

  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.student.fullName);
  late final _department = TextEditingController(
    text: widget.student.department,
  );
  late final _email = TextEditingController(text: widget.student.email);
  late final _phone = TextEditingController(text: widget.student.phone);
  late final _github = TextEditingController(text: widget.student.github);
  late String _level = widget.student.level;

  @override
  void dispose() {
    _name.dispose();
    _department.dispose();
    _email.dispose();
    _phone.dispose();
    _github.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      widget.student.copyWith(
        fullName: _name.text.trim(),
        department: _department.text.trim(),
        level: _level,
        email: _email.text.trim(),
        phone: _phone.text.trim(),
        // The card adds the @ itself.
        github: _github.text.trim().replaceFirst('@', ''),
      ),
    );
  }

  static FormFieldValidator<String> _required(String message) =>
      (input) => (input ?? '').trim().isEmpty ? message : null;

  static String? _validateEmail(String? input) =>
      RegExp(r'^\S+@\S+\.\S+$').hasMatch((input ?? '').trim())
      ? null
      : 'Enter a valid email';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit profile'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(onPressed: _save, child: const Text('Save')),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 16,
              children: [
                TextFormField(
                  initialValue: widget.student.matricNumber,
                  enabled: false,
                  decoration: const InputDecoration(
                    labelText: 'Matric number',
                    helperText: 'Only the school admin can change this',
                    suffixIcon: Icon(Icons.lock_outline),
                    border: OutlineInputBorder(),
                  ),
                ),
                _field(
                  _name,
                  'Full name',
                  _required('Enter your full name'),
                  capitalization: TextCapitalization.words,
                ),
                _field(
                  _department,
                  'Department',
                  _required('Enter your department'),
                  capitalization: TextCapitalization.words,
                ),
                DropdownButtonFormField<String>(
                  initialValue: _level,
                  decoration: const InputDecoration(
                    labelText: 'Level',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final level in {..._levels, widget.student.level})
                      DropdownMenuItem(value: level, child: Text(level)),
                  ],
                  onChanged: (level) => setState(() => _level = level!),
                ),
                _field(
                  _email,
                  'Email',
                  _validateEmail,
                  keyboard: TextInputType.emailAddress,
                ),
                _field(
                  _phone,
                  'Phone',
                  _required('Enter your phone number'),
                  keyboard: TextInputType.phone,
                ),
                _field(
                  _github,
                  'GitHub username',
                  _required('Enter your GitHub username'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    FormFieldValidator<String> validator, {
    TextInputType? keyboard,
    TextCapitalization capitalization = TextCapitalization.none,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboard,
      textCapitalization: capitalization,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
