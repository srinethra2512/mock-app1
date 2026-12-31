import 'package:flutter/material.dart';

import '../data/activity_data.dart';

class MatchingGameScreen extends StatefulWidget {
  const MatchingGameScreen({super.key});

  @override
  State<MatchingGameScreen> createState() => _MatchingGameScreenState();
}

class _MatchingGameScreenState extends State<MatchingGameScreen> {
  late final List<String> _rightItems;
  String? _selectedLeft;
  final Map<String, String> _matches = {};
  final Set<String> _wrongRight = {};

  @override
  void initState() {
    super.initState();
    _rightItems = ActivityData.matchingPairs.map((e) => e.right).toList()..shuffle();
  }

  void _selectLeft(String left) {
    setState(() {
      _selectedLeft = left;
      _wrongRight.clear();
    });
  }

  void _selectRight(String right) {
    final left = _selectedLeft;
    if (left == null) return;
    final correct = ActivityData.matchingPairs.any((p) => p.left == left && p.right == right);
    setState(() {
      if (correct) {
        _matches[left] = right;
        _selectedLeft = null;
        _wrongRight.clear();
      } else {
        _wrongRight.add(right);
      }
    });
  }

  void _reset() {
    setState(() {
      _matches.clear();
      _selectedLeft = null;
      _wrongRight.clear();
      _rightItems.shuffle();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final allDone = _matches.length == ActivityData.matchingPairs.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Matching Game'),
        actions: [IconButton(onPressed: _reset, tooltip: 'Reset', icon: const Icon(Icons.refresh_rounded))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Match the cultural item', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Tap an item on the left, then tap its correct match on the right.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
            const SizedBox(height: 20),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ListView(
                      children: ActivityData.matchingPairs.map((pair) {
                        final matched = _matches.containsKey(pair.left);
                        final selected = _selectedLeft == pair.left;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: matched ? null : () => _selectLeft(pair.left),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: matched ? Colors.green.withOpacity(0.12) : (selected ? colorScheme.primaryContainer : Colors.white),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: matched ? Colors.green : (selected ? colorScheme.primary : colorScheme.outlineVariant.withOpacity(0.5))),
                              ),
                              child: Text(pair.left, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ListView(
                      children: _rightItems.map((right) {
                        final matched = _matches.containsValue(right);
                        final wrong = _wrongRight.contains(right);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: matched ? null : () => _selectRight(right),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: matched ? Colors.green.withOpacity(0.12) : (wrong ? Colors.red.withOpacity(0.10) : Colors.white),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: matched ? Colors.green : (wrong ? Colors.red : colorScheme.outlineVariant.withOpacity(0.5))),
                              ),
                              child: Text(right, style: theme.textTheme.bodyMedium),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            if (allDone)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.12), borderRadius: BorderRadius.circular(16)),
                child: Text('Great job! You matched all cultural items.', style: theme.textTheme.titleMedium?.copyWith(color: Colors.green.shade800, fontWeight: FontWeight.w700)),
              ),
          ],
        ),
      ),
    );
  }
}
