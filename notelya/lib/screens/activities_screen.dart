import 'package:flutter/material.dart';

import 'checklist_screen.dart';
import 'matching_game_screen.dart';
import 'quiz_list_screen.dart';
import 'writing_task_screen.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
            'Practice what you learn with quizzes, matching games, and writing tasks.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          _ActivityCard(
            title: 'Culture Quizzes',
            description: 'Answer 5-question quizzes for each topic with score and correct answers.',
            icon: Icons.quiz_outlined,
            color: const Color(0xFFD97745),
            meta: '7 topics • 5 Qs',
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const QuizListScreen())),
          ),
          _ActivityCard(
            title: 'Matching Game',
            description: 'Match cultural items like Pongal, Bharatanatyam, and Tanjore painting to their meanings.',
            icon: Icons.extension_outlined,
            color: const Color(0xFF7A8B4A),
            meta: '4 pairs',
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const MatchingGameScreen())),
          ),
          _ActivityCard(
            title: 'Writing Tasks',
            description: 'Write short reflections about festivals, heritage places, and cultural art forms.',
            icon: Icons.edit_note_rounded,
            color: const Color(0xFF5C7FA6),
            meta: '3 prompts',
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const WritingTaskScreen())),
          ),
          _ActivityCard(
            title: 'Cultural Checklists',
            description: 'Tick off cultural exploration tasks and track your learning progress.',
            icon: Icons.checklist_rounded,
            color: const Color(0xFF7A6AAE),
            meta: 'Track progress',
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ChecklistScreen())),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String meta;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.meta,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: color.withOpacity(0.14), borderRadius: BorderRadius.circular(16)),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(color: colorScheme.secondaryContainer, borderRadius: BorderRadius.circular(20)),
                            child: Text(meta, style: theme.textTheme.labelSmall?.copyWith(color: colorScheme.onSecondaryContainer, fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(description, style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.45)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text('Start', style: theme.textTheme.labelLarge?.copyWith(color: color, fontWeight: FontWeight.w700)),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward_rounded, size: 18, color: color),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
