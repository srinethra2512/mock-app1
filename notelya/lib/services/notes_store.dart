import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/note.dart';

class NotesStore extends ChangeNotifier {
  NotesStore._();
  static final NotesStore instance = NotesStore._();
  static const _key = 'notelya_notes';

  final List<Note> _notes = [];
  bool _loaded = false;

  List<Note> get notes => List.unmodifiable(_notes);

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null && raw.isNotEmpty) {
      final list = (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();
      _notes
        ..clear()
        ..addAll(list.map((m) => Note(
              id: m['id'] as String,
              title: m['title'] as String? ?? '',
              content: m['content'] as String? ?? '',
              createdAt: DateTime.tryParse(m['createdAt'] as String? ?? '') ?? DateTime.now(),
              updatedAt: DateTime.tryParse(m['updatedAt'] as String? ?? '') ?? DateTime.now(),
            )));
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final list = _notes
        .map((n) => {
              'id': n.id,
              'title': n.title,
              'content': n.content,
              'createdAt': n.createdAt.toIso8601String(),
              'updatedAt': n.updatedAt.toIso8601String(),
            })
        .toList();
    await prefs.setString(_key, jsonEncode(list));
  }

  Future<void> addNote({required String title, required String content}) async {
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
    await _save();
  }

  Future<void> updateNote(String id, {required String title, required String content}) async {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index == -1) return;
    _notes[index] = _notes[index].copyWith(
      title: title.trim().isEmpty ? 'Untitled note' : title.trim(),
      content: content.trim(),
      updatedAt: DateTime.now(),
    );
    notifyListeners();
    await _save();
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _save();
  }
}
