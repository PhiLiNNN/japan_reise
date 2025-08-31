import 'package:flutter/material.dart';

Future<String?> promptAddMeal(BuildContext context) {
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Add meal'),
      content: TextField(
        controller: controller,
        autofocus: false,
        decoration: const InputDecoration(hintText: 'e.g., Spaghetti'),
        textInputAction: TextInputAction.done,
        onSubmitted: (v) => Navigator.of(context).pop(v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(controller.text),
          child: const Text('Add'),
        ),
      ],
    ),
  );
}

Future<int?> promptCount(BuildContext context,
    {required int max, required int initial}) {
  int selected = initial;

  return showDialog<int>(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (context, setLocal) => AlertDialog(
        title: const Text('Number of meals'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Meals: $selected'),
            Slider(
              value: selected.toDouble(),
              min: 1,
              max: max.toDouble(),
              divisions: max > 1 ? max - 1 : null,
              label: '$selected',
              onChanged: (v) => setLocal(() => selected = v.round()),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, selected),
            child: const Text('Generate'),
          ),
        ],
      ),
    ),
  );
}
