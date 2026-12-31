import 'package:flutter/foundation.dart';

class ChecklistStore extends ChangeNotifier {
  ChecklistStore._();
  static final ChecklistStore instance = ChecklistStore._();

  final Set<String> _completed = <String>{};

  bool isDone(String itemId) => _completed.contains(itemId);

  void toggle(String itemId) {
    if (_completed.contains(itemId)) {
      _completed.remove(itemId);
    } else {
      _completed.add(itemId);
    }
    notifyListeners();
  }

  int completedCount(Iterable<String> itemIds) {
    return itemIds.where(_completed.contains).length;
  }
}
