import 'package:flutter/material.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final activities = const [
      _ActivityItem(
        title: 'Daily Culture Quiz',
        description: 'Test what you know about India\'s heritage with quick questions.',
        icon: Icons.quiz_outlined,
        color: Color(0xFFD97745),
        status: 'Coming soon',
      ),
      _ActivityItem(
        title: 'Match the Tradition',
        description: 'Match festivals, foods, and art forms to their regions.',
        icon: Icons.extension_outlined,
        color: Color(0xFF7A8B4A),
        status: 'Coming soon',
      ),
      _ActivityItem(
        title: 'Culture Story Cards',
        description: 'Read short stories about monuments, heroes, and local customs.',
        icon: Icons.auto_stories_outlined,
        color: Color(0xFF5C7FA6),
        status: 'Coming soon',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Activities')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(
            'Learn by doing',
            style: theme.textTheme.headlineMedium?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 8),
          Text(
            'Fun activities will help you remember India\'s culture and heritage.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          ...activities.map((item) => _ActivityCard(item: item)),
        ],
      ),
    );
  }
}

class _ActivityItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String status;

  const _ActivityItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.status,
  });
}

class _ActivityCard extends StatelessWidget {
  final _ActivityItem item;

  const _ActivityCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(item.icon, color: item.color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.status,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
