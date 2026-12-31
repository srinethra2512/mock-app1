import 'package:flutter/material.dart';

import '../data/activity_data.dart';
import '../models/activity_models.dart';

class WritingTaskScreen extends StatefulWidget {
  const WritingTaskScreen({super.key});

  @override
  State<WritingTaskScreen> createState() => _WritingTaskScreenState();
}

class _WritingTaskScreenState extends State<WritingTaskScreen> {
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, String> _saved = {};

  @override
  void initState() {
    super.initState();
    for (final task in ActivityData.writingTasks) {
      _controllers[task.id] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _save(WritingTask task) {
    final text = _controllers[task.id]!.text.trim();
    setState(() => _saved[task.id] = text);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text.isEmpty ? 'Write something before saving.' : 'Your response was saved.')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Writing Tasks')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Express what you learned', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Pick a prompt and write your thoughts about Indian culture and heritage.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5)),
          const SizedBox(height: 20),
          ...ActivityData.writingTasks.map((task) {
            final controller = _controllers[task.id]!;
            final savedText = _saved[task.id];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(task.prompt, style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.45)),
                  const SizedBox(height: 8),
                  Text('Hint: ${task.hint}', style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    minLines: 3,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: 'Write your answer here...',
                      filled: true,
                      fillColor: colorScheme.surfaceContainerHighest.withOpacity(0.25),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.5))),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.5))),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      FilledButton.icon(onPressed: () => _save(task), icon: const Icon(Icons.save_outlined), label: const Text('Save')),
                      const SizedBox(width: 10),
                      if (savedText != null && savedText.isNotEmpty)
                        Text('Saved ✓', style: theme.textTheme.labelLarge?.copyWith(color: Colors.green.shade700, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
