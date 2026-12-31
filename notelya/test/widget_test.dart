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
    expect(find.text('Taj Mahal'), findsOneWidget);
    expect(find.text('Cultural categories'), findsOneWidget);
    expect(find.byIcon(Icons.search_rounded), findsOneWidget);

    // Bottom navigation
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Explore'), findsWidgets);
    expect(find.text('Activities'), findsOneWidget);
    expect(find.text('My Notebook'), findsOneWidget);

    // Switch to Explore tab
    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    expect(find.text('Explore India by theme'), findsOneWidget);
    expect(find.text('Category filters'), findsOneWidget);
    expect(find.text('Cultural topic collections'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);

    // Switch to My Notebook tab
    await tester.tap(find.text('My Notebook').last);
    await tester.pumpAndSettle();
    expect(find.text('Your learning notes'), findsOneWidget);
  });
}