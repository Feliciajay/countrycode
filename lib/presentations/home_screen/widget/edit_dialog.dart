import 'package:countries_todo_app/presentations/home_screen/widget/to_do_items.dart';
import 'package:flutter/material.dart';

Future<String?> showEditDialog(BuildContext context, String initialText) {
  final ctrl = TextEditingController(text: initialText);

  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Edit task'),
      content: TextField(controller: ctrl, autofocus: true),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, ctrl.text.trim()),
          child: const Text('Save'),
        ),
      ],
    ),
  );
}
