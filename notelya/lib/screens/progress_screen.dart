import 'package:flutter/material.dart';

import '../data/activity_data.dart';
import '../data/culture_data.dart';
import '../services/bookmark_store.dart';
import '../services/checklist_store.dart';
import '../services/progress_store.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final progress = ProgressStore.instance;
    final bookmarks = BookmarkStore.instance;
    final checklist = ChecklistStore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: AnimatedBuilder(
        animation: Listenable.merge([progress, bookmarks, checklist]),
        builder: (context, _) {
          final totalTopics = CultureData.exploreTopics.length + 1; // + Taj Mahal
          final viewed = progress.viewedTopicIds.length.clamp(0, totalTopics);
          final totalQuizzes = ActivityData.topicQuizzes.length;
          final quizzesDone = progress.completedQuizIds.length;
          final allChecklistIds = ActivityData.checklists.expand((c) => c.items.map((i) => i.id)).toList();
          final checklistDone = checklist.completedCount(allChecklistIds);
          final checklistTotal = allChecklistIds.length;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Your learning progress', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Track completed topics and activities as you explore Indian culture.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5)),
              const SizedBox(height: 20),
              _ProgressCard(
                title: 'Topics explored',
                subtitle: '$viewed of $totalTopics topics completed',
                value: totalTopics == 0 ? 0 : viewed / totalTopics,
                icon: Icons.menu_book_outlined,
                color: const Color(0xFFD97745),
              ),
              const SizedBox(height: 12),
              _ProgressCard(
                title: 'Quizzes completed',
                subtitle: '$quizzesDone of $totalQuizzes quizzes completed',
                value: totalQuizzes == 0 ? 0 : quizzesDone / totalQuizzes,
                icon: Icons.quiz_outlined,
                color: const Color(0xFF5C7FA6),
              ),
              const SizedBox(height: 12),
              _ProgressCard(
                title: 'Checklist activities',
                subtitle: '$checklistDone of $checklistTotal activities ticked',
                value: checklistTotal == 0 ? 0 : checklistDone / checklistTotal,
                icon: Icons.checklist_rounded,
                color: const Color(0xFF7A8B4A),
              ),
              const SizedBox(height: 12),
              _ProgressCard(
                title: 'Saved to notebook',
                subtitle: '${bookmarks.savedTopics.length} favorite topics saved',
                value: bookmarks.savedTopics.isEmpty ? 0 : (bookmarks.savedTopics.length / totalTopics).clamp(0.0, 1.0),
                icon: Icons.bookmark_rounded,
                color: const Color(0xFF7A6AAE),
              ),
              const SizedBox(height: 24),
              Text('Quiz scores', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              ...ActivityData.topicQuizzes.map((quiz) {
                final done = progress.completedQuizIds.contains(quiz.id);
                final score = progress.scoreFor(quiz.id);
                final total = quiz.questions.length;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(quiz.title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))),
                          Text(done ? '$score/$total' : 'Not started', style: theme.textTheme.labelMedium?.copyWith(color: done ? Colors.green.shade700 : colorScheme.onSurfaceVariant, fontWeight: FontWeight.w700)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: done ? score / total : 0, minHeight: 8, backgroundColor: colorScheme.outlineVariant.withOpacity(0.25))),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 16),
              Text('Completed topics', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              if (progress.viewedTopicIds.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
                  child: Text('No topics completed yet. Open a topic to start tracking progress.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
                )
              else
                ...CultureData.exploreTopics.where((t) => progress.viewedTopicIds.contains(t.id)).map((topic) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(backgroundColor: colorScheme.primaryContainer, child: Icon(Icons.check_rounded, color: colorScheme.primary)),
                      title: Text(topic.title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      subtitle: Text(topic.categoryLabel),
                    )),
              if (progress.viewedTopicIds.contains(CultureData.tajMahalTopic.id))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(backgroundColor: colorScheme.primaryContainer, child: Icon(Icons.check_rounded, color: colorScheme.primary)),
                  title: Text(CultureData.tajMahalTopic.title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  subtitle: Text(CultureData.tajMahalTopic.categoryLabel),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double value;
  final IconData icon;
  final Color color;

  const _ProgressCard({required this.title, required this.subtitle, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.14), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                ]),
              ),
              Text('${(value * 100).round()}%', style: theme.textTheme.titleMedium?.copyWith(color: color, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: value.clamp(0.0, 1.0), minHeight: 10, backgroundColor: color.withOpacity(0.12), valueColor: AlwaysStoppedAnimation<Color>(color))),
        ],
      ),
    );
  }
}
