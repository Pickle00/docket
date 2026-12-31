import 'package:flutter/material.dart';

/// Forgetting cannot be undone without pairing again, so it is asked first.
Future<bool> confirmForget(BuildContext context, String deviceName) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text('Forget $deviceName?'),
        content: const Text(
          'It disconnects now. To use it again, you pair it from the start.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialog).pop(true),
            child: const Text('Forget'),
          ),
        ],
      ),
    ) ??
    false;
