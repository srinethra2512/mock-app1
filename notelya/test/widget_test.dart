import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:notelya/app.dart';

void main() {
  testWidgets('Welcome screen renders and navigates to home', (tester) async {
    await tester.pumpWidget(const NotelyaApp());
    await tester.pumpAndSettle();

    expect(find.text('Notelya'), findsWidgets);
    expect(find.text('Explore Indian Culture & Heritage'), findsOneWidget);
    expect(find.text('Start Exploring'), findsOneWidget);

    await tester.tap(find.text('Start Exploring'));
    await tester.pumpAndSettle();

    expect(find.text('Featured cultural topic'), findsOneWidget);
    expect(find.text('Taj Mahal'), findsOneWidget);
    expect(find.text('Cultural categories'), findsOneWidget);
    expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    expect(find.text('Monuments'), findsOneWidget);
    expect(find.text('Festivals'), findsOneWidget);
  });
}
