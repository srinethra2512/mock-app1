import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:notelya/app.dart';

void main() {
  testWidgets('Welcome screen renders and navigates to main shell', (tester) async {
    await tester.pumpWidget(const NotelyaApp());
    await tester.pumpAndSettle();

    expect(find.text('Notelya'), findsWidgets);
    expect(find.text('Explore Indian Culture & Heritage'), findsOneWidget);
    expect(find.text('Start Exploring'), findsOneWidget);

    await tester.tap(find.text('Start Exploring'));
    await tester.pumpAndSettle();

    // Home tab
    expect(find.text('Featured cultural topic'), findsOneWidget);
    expect(find.text('Did you know?'), findsWidgets);
    expect(find.text('Taj Mahal'), findsOneWidget);
    expect(find.text('Cultural categories'), findsOneWidget);
    expect(find.byIcon(Icons.search_rounded), findsOneWidget);

    // Search feature
    await tester.tap(find.text('Search by title, category, or keyword...'));
    await tester.pumpAndSettle();
    expect(find.text('Search'), findsWidgets);
    await tester.enterText(find.byType(TextField), 'Pongal');
    await tester.pumpAndSettle();
    expect(find.text('Pongal'), findsWidgets);
    await tester.tap(find.text('Pongal').last);
    await tester.pumpAndSettle();
    expect(find.text('Audio Summary'), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Important Points'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    // Open featured topic detail page
    await tester.tap(find.text('Taj Mahal').first);
    await tester.pumpAndSettle();
    expect(find.text('Audio Summary'), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Important Points'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    // Switch to Explore tab
    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    expect(find.text('Explore India by theme'), findsOneWidget);
    expect(find.text('Category filters'), findsOneWidget);
    expect(find.text('Cultural topic collections'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);

    // Open a topic detail page and bookmark it
    await tester.tap(find.text('Diwali').first);
    await tester.pumpAndSettle();
    expect(find.text('Introduction'), findsOneWidget);
    await tester.tap(find.text('Save to My Notebook'));
    await tester.pumpAndSettle();
    expect(find.text('Saved to My Notebook'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    // Switch to My Notebook tab and verify bookmark
    await tester.tap(find.text('My Notebook').last);
    await tester.pumpAndSettle();
    expect(find.text('Saved Topics'), findsOneWidget);
    expect(find.text('My Notes'), findsOneWidget);
    expect(find.text('Diwali'), findsWidgets);
  });
}