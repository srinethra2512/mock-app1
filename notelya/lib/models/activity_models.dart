class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class MatchingPair {
  final String left;
  final String right;

  const MatchingPair({required this.left, required this.right});
}

class WritingTask {
  final String id;
  final String title;
  final String prompt;
  final String hint;

  const WritingTask({
    required this.id,
    required this.title,
    required this.prompt,
    required this.hint,
  });
}

class ChecklistItem {
  final String id;
  final String title;
  final String subtitle;

  const ChecklistItem({required this.id, required this.title, required this.subtitle});
}

class CulturalChecklist {
  final String id;
  final String title;
  final String categoryLabel;
  final List<ChecklistItem> items;

  const CulturalChecklist({
    required this.id,
    required this.title,
    required this.categoryLabel,
    required this.items,
  });
}
