import 'package:flutter/material.dart';

import '../data/timeline_data.dart';

class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final events = TimelineData.events;

    return Scaffold(
      appBar: AppBar(title: const Text('Cultural History Timeline')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text('India through the ages', style: theme.textTheme.headlineMedium?.copyWith(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Explore important periods and events that shaped Indian culture and heritage.', style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5)),
          const SizedBox(height: 24),
          ...List.generate(events.length, (index) {
            final event = events[index];
            final isLast = index == events.length - 1;
            final colors = [
              const Color(0xFFD97745),
              const Color(0xFF7A8B4A),
              const Color(0xFF5C7FA6),
              const Color(0xFF7A6AAE),
              const Color(0xFFE0A63A),
              const Color(0xFFCB6B5A),
              const Color(0xFF2E6B4F),
            ];
            final color = colors[index % colors.length];

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 44,
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: color.withOpacity(0.14), shape: BoxShape.circle, border: Border.all(color: color.withOpacity(0.4))),
                          child: Center(child: Text(event.iconLabel, style: const TextStyle(fontSize: 18))),
                        ),
                        if (!isLast)
                          Expanded(child: Container(width: 3, margin: const EdgeInsets.symmetric(vertical: 4), decoration: BoxDecoration(color: color.withOpacity(0.25), borderRadius: BorderRadius.circular(4)))),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
                              child: Text(event.years, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12)),
                            ),
                            const SizedBox(height: 10),
                            Text(event.period, style: theme.textTheme.labelLarge?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            Text(event.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                            const SizedBox(height: 8),
                            Text(event.description, style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.55)),
                          ],
                        ),
                      ),
                    ),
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
