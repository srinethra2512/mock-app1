import 'package:flutter/material.dart';

import '../models/cultural_topic.dart';
import '../services/bookmark_store.dart';
import '../services/progress_store.dart';
import '../utils/share_helper.dart';
import '../widgets/audio_summary_card.dart';

class TopicDetailScreen extends StatelessWidget {
  final CulturalTopic topic;

  const TopicDetailScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final store = BookmarkStore.instance;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ProgressStore.instance.markTopicViewed(topic.id);
    });

    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final isSaved = store.isSaved(topic.id);
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                stretch: true,
                backgroundColor: colorScheme.surface,
                foregroundColor: Colors.white,
                actions: [
                  IconButton(
                    tooltip: 'Share on WhatsApp',
                    onPressed: () {
                      final text =
                          'Learn about ${topic.title} on Notelya!\n\n${topic.description}\n\nLocation: ${topic.location}';
                      ShareHelper.shareOnWhatsApp(context, text);
                    },
                    icon: const Icon(Icons.share_outlined),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: IconButton(
                      tooltip: isSaved ? 'Remove bookmark' : 'Save to notebook',
                      onPressed: () => store.toggle(topic),
                      icon: Icon(isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsetsDirectional.only(start: 56, end: 56, bottom: 16),
                  title: Text(
                    topic.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white, fontSize: 18),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        topic.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: colorScheme.primaryContainer,
                            child: Icon(Icons.image_outlined, size: 64, color: colorScheme.primary),
                          );
                        },
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.transparent, Color(0xAA000000)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 60,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.92),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            topic.categoryLabel,
                            style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w700, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _MetaChip(icon: Icons.place_outlined, label: topic.location),
                          _MetaChip(icon: Icons.local_offer_outlined, label: topic.tag),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => store.toggle(topic),
                          icon: Icon(isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
                          label: Text(isSaved ? 'Saved to My Notebook' : 'Save to My Notebook'),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(topic.title, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Text(
                        topic.description,
                        style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w600, height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      AudioSummaryCard(
                        title: topic.title,
                        summary: '${topic.introduction} ${topic.history}',
                      ),
                      const SizedBox(height: 16),
                      _SectionCard(
                        icon: Icons.menu_book_outlined,
                        title: 'Introduction',
                        child: Text(topic.introduction, style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.7)),
                      ),
                      const SizedBox(height: 16),
                      _SectionCard(
                        icon: Icons.history_edu_outlined,
                        title: 'History',
                        child: Text(topic.history, style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.7)),
                      ),
                      const SizedBox(height: 16),
                      _SectionCard(
                        icon: Icons.stars_rounded,
                        title: 'Important Points',
                        child: Column(
                          children: topic.importantPoints.map((point) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(top: 4),
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(color: colorScheme.primary, shape: BoxShape.circle),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(point, style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.55)),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: colorScheme.secondaryContainer.withOpacity(0.7), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colorScheme.onSecondaryContainer),
          const SizedBox(width: 6),
          Flexible(child: Text(label, style: TextStyle(color: colorScheme.onSecondaryContainer, fontWeight: FontWeight.w600, fontSize: 13))),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;
  const _SectionCard({required this.icon, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 38, height: 38, decoration: BoxDecoration(color: colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)), child: Icon(icon, size: 20, color: colorScheme.primary)),
              const SizedBox(width: 12),
              Text(title, style: theme.textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
