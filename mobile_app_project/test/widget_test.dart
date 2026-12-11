import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_project/main.dart';

void main() {
  testWidgets('App loads Home and switches to Quests', (WidgetTester tester) async {
    await tester.pumpWidget(const RoboQuestApp());

    // Starts on Home tab showing Core Chip
    expect(find.text('Core Chip'), findsOneWidget);

    // Switch to Quests tab
    await tester.tap(find.text('Quests'));
    await tester.pumpAndSettle();
    expect(find.text('Learn Flutter StatefulWidget'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
