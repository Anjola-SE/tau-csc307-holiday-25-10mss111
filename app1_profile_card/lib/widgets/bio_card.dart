import 'package:material_ui/material_ui.dart';

/// Shows the bio. Tapping the card edits it.
class BioCard extends StatelessWidget {
  const BioCard({super.key, required this.bio, required this.onChanged});

  final String bio;
  final ValueChanged<String> onChanged;

  Future<void> _edit(BuildContext context) async {
    final edited = await showDialog<String>(
      context: context,
      builder: (_) => _BioDialog(initialBio: bio),
    );
    if (edited != null) onChanged(edited);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _edit(context),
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
                bio.isEmpty ? 'Tap to write something about you.' : bio,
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
