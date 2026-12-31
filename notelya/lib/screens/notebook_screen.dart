import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/bookmark_store.dart';
import '../services/notes_store.dart';
import 'note_editor_screen.dart';
import 'topic_detail_screen.dart';

class NotebookScreen extends StatelessWidget {
  const NotebookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bookmarkStore = BookmarkStore.instance;
    final notesStore = NotesStore.instance;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Notebook'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Saved Topics'),
              Tab(text: 'My Notes'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NoteEditorScreen()));
          },
          icon: const Icon(Icons.add_rounded),
          label: const Text('New note'),
        ),
        body: AnimatedBuilder(
          animation: Listenable.merge([bookmarkStore, notesStore]),
          builder: (context, _) {
            final saved = bookmarkStore.savedTopics;
            final notes = notesStore.notes;
            return TabBarView(
              children: [
                _SavedTopicsTab(saved: saved, bookmarkStore: bookmarkStore),
                _NotesTab(notes: notes, notesStore: notesStore),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SavedTopicsTab extends StatelessWidget {
  final List saved;
  final BookmarkStore bookmarkStore;

  const _SavedTopicsTab({required this.saved, required this.bookmarkStore});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (saved.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: _EmptyState(
          icon: Icons.bookmark_border_rounded,
          title: 'No saved topics yet',
          message: 'Open a topic and tap the bookmark icon to save it here.',
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      itemCount: saved.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final topic = saved[index];
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => TopicDetailScreen(topic: topic))),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: SizedBox(
                      width: 76,
                      height: 76,
                      child: Image.network(topic.imageUrl, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(color: colorScheme.primaryContainer.withOpacity(0.4), child: Icon(Icons.image_outlined, color: colorScheme.primary))),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(topic.categoryLabel, style: theme.textTheme.labelMedium?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(topic.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(topic.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  IconButton(tooltip: 'Remove bookmark', onPressed: () => bookmarkStore.remove(topic.id), icon: Icon(Icons.bookmark_rounded, color: colorScheme.primary)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NotesTab extends StatelessWidget {
  final List<Note> notes;
  final NotesStore notesStore;

  const _NotesTab({required this.notes, required this.notesStore});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Personal research notes', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Write, edit, and save your own notes while learning.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          Expanded(
            child: notes.isEmpty
                ? _EmptyState(icon: Icons.note_alt_outlined, title: 'No notes yet', message: 'Tap "New note" to write and save your research notes.')
                : ListView.separated(
                    itemCount: notes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final note = notes[index];
                      return Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => NoteEditorScreen(note: note))),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(width: 42, height: 42, decoration: BoxDecoration(color: colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)), child: Icon(Icons.edit_note_rounded, color: colorScheme.primary)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(note.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                                      const SizedBox(height: 4),
                                      Text(note.content.isEmpty ? 'No content yet' : note.content, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.4)),
                                      const SizedBox(height: 8),
                                      Text('Updated ${_formatDate(note.updatedAt)}', style: theme.textTheme.labelSmall?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Delete note',
                                  onPressed: () => notesStore.deleteNote(note.id),
                                  icon: Icon(Icons.delete_outline_rounded, color: colorScheme.error),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const _EmptyState({required this.icon, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 72, height: 72, decoration: BoxDecoration(color: colorScheme.primaryContainer, borderRadius: BorderRadius.circular(22)), child: Icon(icon, size: 36, color: colorScheme.primary)),
          const SizedBox(height: 18),
          Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5)),
        ],
      ),
    );
  }
}
