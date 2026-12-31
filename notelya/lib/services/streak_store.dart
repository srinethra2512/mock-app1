import 'package:flutter/foundation.dart';

class StreakStore extends ChangeNotifier {
  StreakStore._();
  static final StreakStore instance = StreakStore._();

  int _streakDays = 1;
  DateTime _lastActiveDate = DateTime.now();
  bool _todayCompleted = false;

  int get streakDays => _streakDays;
  bool get todayCompleted => _todayCompleted;

  void recordActivity() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final last = DateTime(_lastActiveDate.year, _lastActiveDate.month, _lastActiveDate.day);
    final diff = today.difference(last).inDays;

    if (diff == 0) {
      _todayCompleted = true;
      notifyListeners();
      return;
    }

    if (diff == 1) {
      _streakDays += 1;
    } else {
      _streakDays = 1;
    }
    _lastActiveDate = now;
    _todayCompleted = true;
    notifyListeners();
  }

  void ensureTodayCounted() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final last = DateTime(_lastActiveDate.year, _lastActiveDate.month, _lastActiveDate.day);
    if (today.isAfter(last)) {
      // New day opened; count as active day when user uses app.
      recordActivity();
    } else {
      _todayCompleted = true;
    }
  }
}
