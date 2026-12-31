import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/culture_data.dart';
import '../models/cultural_topic.dart';

class BookmarkStore extends ChangeNotifier {
  BookmarkStore._();
  static final BookmarkStore instance = BookmarkStore._();
  static const _key = 'notelya_bookmarked_topic_ids';

  final List<CulturalTopic> _savedTopics = [];
  bool _loaded = false;

  List<CulturalTopic> get savedTopics => List.unmodifiable(_savedTopics);

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null && raw.isNotEmpty) {
      final ids = (jsonDecode(raw) as List<dynamic>).cast<String>();
      final all = <CulturalTopic>[CultureData.tajMahalTopic, ...CultureData.exploreTopics];
      _savedTopics
        ..clear()
        ..addAll(ids.map((id) => all.where((t) => t.id == id)).expand((e) => e));
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_savedTopics.map((t) => t.id).toList()));
  }

  bool isSaved(String topicId) {
    return _savedTopics.any((topic) => topic.id == topicId);
  }

  Future<void> toggle(CulturalTopic topic) async {
    if (isSaved(topic.id)) {
      _savedTopics.removeWhere((t) => t.id == topic.id);
    } else {
      _savedTopics.insert(0, topic);
    }
    notifyListeners();
    await _save();
  }

  Future<void> remove(String topicId) async {
    _savedTopics.removeWhere((t) => t.id == topicId);
    notifyListeners();
    await _save();
  }
}
