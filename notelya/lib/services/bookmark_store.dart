import 'package:flutter/foundation.dart';

import '../models/cultural_topic.dart';

class BookmarkStore extends ChangeNotifier {
  BookmarkStore._();
  static final BookmarkStore instance = BookmarkStore._();

  final List<CulturalTopic> _savedTopics = [];

  List<CulturalTopic> get savedTopics => List.unmodifiable(_savedTopics);

  bool isSaved(String topicId) {
    return _savedTopics.any((topic) => topic.id == topicId);
  }

  void toggle(CulturalTopic topic) {
    if (isSaved(topic.id)) {
      _savedTopics.removeWhere((t) => t.id == topic.id);
    } else {
      _savedTopics.insert(0, topic);
    }
    notifyListeners();
  }

  void remove(String topicId) {
    _savedTopics.removeWhere((t) => t.id == topicId);
    notifyListeners();
  }
}
