import 'package:flutter/material.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({
    super.key,
    required this.weeklyPlan,
    required this.onGenerate,
    required this.onClear,
  });

  final List<String> weeklyPlan;
  final VoidCallback onGenerate;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton(
          onPressed: onGenerate,
          child: const Text('Generate weekly plan'),
        ),
        OutlinedButton(
          onPressed: onClear,
          child: const Text('Clear plan'),
        ),
        const SizedBox(height: 16),
        if (weeklyPlan.isEmpty)
          const Text('No plan yet.')
        else
          Expanded(
            child: ListView(
              children: weeklyPlan
                  .map((m) => ListTile(
                        leading: const Icon(Icons.restaurant),
                        title: Text(m),
                      ))
                  .toList(),
            ),
          ),
      ],
    );
  }
}
