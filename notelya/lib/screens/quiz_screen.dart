import 'package:flutter/material.dart';

import '../data/activity_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  void _select(int optionIndex) {
    if (_answered) return;
    final question = ActivityData.quizQuestions[_index];
    setState(() {
      _selected = optionIndex;
      _answered = true;
      if (optionIndex == question.correctIndex) _score++;
    });
  }

  void _next() {
    if (_index < ActivityData.quizQuestions.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Quiz complete!'),
          content: Text('You scored $_score out of ${ActivityData.quizQuestions.length}.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _index = 0;
                  _score = 0;
                  _selected = null;
                  _answered = false;
                });
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final question = ActivityData.quizQuestions[_index];

    return Scaffold(
      appBar: AppBar(title: const Text('Culture Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Question ${_index + 1} of ${ActivityData.quizQuestions.length}', style: theme.textTheme.labelLarge?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: (_index + 1) / ActivityData.quizQuestions.length, minHeight: 8, borderRadius: BorderRadius.circular(10)),
            const SizedBox(height: 24),
            Text(question.question, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, height: 1.3)),
            const SizedBox(height: 20),
            ...List.generate(question.options.length, (i) {
              final isCorrect = i == question.correctIndex;
              final isSelected = i == _selected;
              Color? bg;
              Color? border;
              if (_answered && isCorrect) {
                bg = Colors.green.withOpacity(0.12);
                border = Colors.green;
              } else if (_answered && isSelected && !isCorrect) {
                bg = Colors.red.withOpacity(0.10);
                border = Colors.red;
              }
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _select(i),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: bg ?? Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border ?? colorScheme.outlineVariant.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(question.options[i], style: theme.textTheme.bodyLarge)),
                        if (_answered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
                        if (_answered && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (_answered) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: colorScheme.primaryContainer.withOpacity(0.45), borderRadius: BorderRadius.circular(14)),
                child: Text(question.explanation, style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.45)),
              ),
              const Spacer(),
              SizedBox(width: double.infinity, child: FilledButton(onPressed: _next, child: Text(_index == ActivityData.quizQuestions.length - 1 ? 'Finish' : 'Next question'))),
            ] else const Spacer(),
            if (!_answered) Text('Score: $_score', style: theme.textTheme.labelLarge?.copyWith(color: colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
