import 'package:flutter_test/flutter_test.dart';

import 'package:notelya/app.dart';

void main() {
  testWidgets('Notelya home renders', (tester) async {
    await tester.pumpWidget(const NotelyaApp());
    await tester.pumpAndSettle();

    expect(find.text('Notelya'), findsWidgets);
    expect(find.text('Explore categories'), findsOneWidget);
    expect(find.text('Monuments'), findsOneWidget);
    expect(find.text('Festivals'), findsOneWidget);
  });
}
