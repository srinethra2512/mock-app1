import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChecklistStore extends ChangeNotifier {
  ChecklistStore._();
  static final ChecklistStore instance = ChecklistStore._();
  static const _key = 'notelya_checklist_completed';

  final Set<String> _completed = <String>{};
  bool _loaded = false;

  bool isDone(String itemId) => _completed.contains(itemId);

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null && raw.isNotEmpty) {
      _completed
        ..clear()
        ..addAll((jsonDecode(raw) as List<dynamic>).cast<String>());
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_completed.toList()));
  }

  Future<void> toggle(String itemId) async {
    if (_completed.contains(itemId)) {
      _completed.remove(itemId);
    } else {
      _completed.add(itemId);
    }
    notifyListeners();
    await _save();
  }

  int completedCount(Iterable<String> itemIds) {
    return itemIds.where(_completed.contains).length;
  }
}
