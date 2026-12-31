import 'package:flutter/material.dart';

import 'app.dart';
import 'services/bookmark_store.dart';
import 'services/checklist_store.dart';
import 'services/notes_store.dart';
import 'services/progress_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    BookmarkStore.instance.load(),
    NotesStore.instance.load(),
    ChecklistStore.instance.load(),
    ProgressStore.instance.load(),
  ]);
  runApp(const NotelyaApp());
}
