import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressStore extends ChangeNotifier {
  ProgressStore._();
  static final ProgressStore instance = ProgressStore._();
  static const _viewedKey = 'notelya_viewed_topics';
  static const _quizKey = 'notelya_completed_quizzes';
  static const _scoresKey = 'notelya_quiz_scores';

  final Set<String> _viewedTopicIds = <String>{};
  final Set<String> _completedQuizIds = <String>{};
  final Map<String, int> _quizScores = <String, int>{};
  bool _loaded = false;

  Set<String> get viewedTopicIds => _viewedTopicIds;
  Set<String> get completedQuizIds => _completedQuizIds;
  Map<String, int> get quizScores => Map.unmodifiable(_quizScores);

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final viewed = prefs.getString(_viewedKey);
    final quizzes = prefs.getString(_quizKey);
    final scores = prefs.getString(_scoresKey);
    if (viewed != null && viewed.isNotEmpty) _viewedTopicIds.addAll((jsonDecode(viewed) as List<dynamic>).cast<String>());
    if (quizzes != null && quizzes.isNotEmpty) _completedQuizIds.addAll((jsonDecode(quizzes) as List<dynamic>).cast<String>());
    if (scores != null && scores.isNotEmpty) {
      final map = (jsonDecode(scores) as Map<String, dynamic>);
      _quizScores.addAll(map.map((k, v) => MapEntry(k, (v as num).toInt())));
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_viewedKey, jsonEncode(_viewedTopicIds.toList()));
    await prefs.setString(_quizKey, jsonEncode(_completedQuizIds.toList()));
    await prefs.setString(_scoresKey, jsonEncode(_quizScores));
  }

  void markTopicViewed(String topicId) {
    if (_viewedTopicIds.add(topicId)) {
      notifyListeners();
      _save();
    }
  }

  void markQuizCompleted(String quizId, int score, int total) {
    _completedQuizIds.add(quizId);
    _quizScores[quizId] = score;
    notifyListeners();
    _save();
  }

  int scoreFor(String quizId) => _quizScores[quizId] ?? 0;
}
