import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Shows the bio. Tapping the card edits it, and the text stays on the device.
class BioCard extends StatefulWidget {
  const BioCard({super.key, required this.defaultBio});

  /// Shown until the student saves their own bio.
  final String defaultBio;

  @override
  State<BioCard> createState() => _BioCardState();
}

class _BioCardState extends State<BioCard> {
  static const _storageKey = 'bio';

  late String _bio = widget.defaultBio;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_storageKey);
    if (saved != null && mounted) setState(() => _bio = saved);
  }

  Future<void> _edit() async {
    final edited = await showDialog<String>(
      context: context,
      builder: (_) => _BioDialog(initialBio: _bio),
    );
    if (edited == null || !mounted) return;
    setState(() => _bio = edited);
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_storageKey, edited);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _edit,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Add to bio',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: theme.colorScheme.primary,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _bio.isEmpty ? 'Tap to write something about you.' : _bio,
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pops with the new bio, or null when cancelled.
class _BioDialog extends StatefulWidget {
  const _BioDialog({required this.initialBio});

  final String initialBio;

  @override
  State<_BioDialog> createState() => _BioDialogState();
}

class _BioDialogState extends State<_BioDialog> {
  late final _controller = TextEditingController(text: widget.initialBio);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: const Text('Add to bio'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 3,
        maxLines: 6,
        maxLength: 200,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(
          labelText: 'Your bio',
          alignLabelWithHint: true,
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
