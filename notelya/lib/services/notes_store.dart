import 'package:flutter/foundation.dart';

import '../models/note.dart';

class NotesStore extends ChangeNotifier {
  NotesStore._();
  static final NotesStore instance = NotesStore._();

  final List<Note> _notes = [];

  List<Note> get notes => List.unmodifiable(_notes);

  void addNote({required String title, required String content}) {
    final now = DateTime.now();
    _notes.insert(
      0,
      Note(
        id: now.microsecondsSinceEpoch.toString(),
        title: title.trim().isEmpty ? 'Untitled note' : title.trim(),
        content: content.trim(),
        createdAt: now,
        updatedAt: now,
      ),
    );
    notifyListeners();
  }

  void updateNote(String id, {required String title, required String content}) {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index == -1) return;
    _notes[index] = _notes[index].copyWith(
      title: title.trim().isEmpty ? 'Untitled note' : title.trim(),
      content: content.trim(),
      updatedAt: DateTime.now(),
    );
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}
