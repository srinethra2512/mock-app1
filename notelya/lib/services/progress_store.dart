import 'package:flutter/foundation.dart';

class ProgressStore extends ChangeNotifier {
  ProgressStore._();
  static final ProgressStore instance = ProgressStore._();

  final Set<String> _viewedTopicIds = <String>{};
  final Set<String> _completedQuizIds = <String>{};
  final Map<String, int> _quizScores = <String, int>{};

  Set<String> get viewedTopicIds => _viewedTopicIds;
  Set<String> get completedQuizIds => _completedQuizIds;
  Map<String, int> get quizScores => Map.unmodifiable(_quizScores);

  void markTopicViewed(String topicId) {
    if (_viewedTopicIds.add(topicId)) {
      notifyListeners();
    }
  }

  void markQuizCompleted(String quizId, int score, int total) {
    _completedQuizIds.add(quizId);
    _quizScores[quizId] = score;
    notifyListeners();
  }

  int scoreFor(String quizId) => _quizScores[quizId] ?? 0;
}
