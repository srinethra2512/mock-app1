import 'package:flutter/material.dart';

import '../data/activity_data.dart';
import '../services/checklist_store.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final store = ChecklistStore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Cultural Checklists')),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          final allItems = ActivityData.checklists.expand((c) => c.items.map((i) => i.id)).toList();
          final totalDone = store.completedCount(allItems);
          final total = allItems.length;
          final progress = total == 0 ? 0.0 : totalDone / total;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Track your cultural journey', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Tick off activities as you explore Indian culture and heritage.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5)),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [colorScheme.primary, const Color(0xFFE39A5A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Activity tracking', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Text('$totalDone of $total completed', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(value: progress, minHeight: 10, backgroundColor: Colors.white24, valueColor: const AlwaysStoppedAnimation<Color>(Colors.white)),
                    ),
                    const SizedBox(height: 8),
                    Text('${(progress * 100).round()}% complete', style: TextStyle(color: Colors.white.withOpacity(0.9), fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              ...ActivityData.checklists.map((checklist) {
                final ids = checklist.items.map((i) => i.id).toList();
                final done = store.completedCount(ids);
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(checklist.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(color: colorScheme.secondaryContainer, borderRadius: BorderRadius.circular(20)),
                            child: Text('$done/${checklist.items.length}', style: theme.textTheme.labelSmall?.copyWith(color: colorScheme.onSecondaryContainer, fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(checklist.categoryLabel, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 10),
                      ...checklist.items.map((item) {
                        final checked = store.isDone(item.id);
                        return CheckboxListTile(
                          value: checked,
                          onChanged: (_) => store.toggle(item.id),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: colorScheme.primary,
                          title: Text(
                            item.title,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              decoration: checked ? TextDecoration.lineThrough : null,
                              color: checked ? colorScheme.onSurfaceVariant : colorScheme.onSurface,
                            ),
                          ),
                          subtitle: Text(item.subtitle, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                        );
                      }),
                    ],
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
