import 'package:docket/core/network/link_protocol.dart';
import 'package:flutter/material.dart';

Future<String?> showRenameDialog(BuildContext context, String current) =>
    showDialog<String>(
      context: context,
      builder: (_) => _RenameDialog(current: current),
    );

class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.current});

  final String current;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.current,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: const Text('Phone name'),
    content: TextField(
      controller: _name,
      autofocus: true,
      maxLength: LinkProtocol.maxNameLength,
      decoration: const InputDecoration(
        helperText: 'Others on the Wi-Fi see it while the phone is visible.',
        helperMaxLines: 2,
      ),
      onSubmitted: (name) => Navigator.of(context).pop(name),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () => Navigator.of(context).pop(_name.text),
        child: const Text('Save'),
      ),
    ],
  );
}
