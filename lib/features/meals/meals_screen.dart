import 'package:flutter/material.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    required this.meals,
    required this.onRemove,
    required this.onEdit,
    required this.activeIndex,
    required this.onSetActive,
  });

  final List<String> meals;
  final Future<void> Function(int index) onRemove;
  final Future<void> Function(int index) onEdit;
  final int? activeIndex;
  final void Function(int? index) onSetActive;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Total meals: ${meals.length}'),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];
              final isActive = activeIndex == index;

              return ListTile(
                key: ValueKey('${meal}_$index'),
                title: Text(meal),
                onTap: () => onSetActive(isActive ? null : index),
                trailing: isActive
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () async => await onEdit(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async => await onRemove(index),
                          ),
                        ],
                      )
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
