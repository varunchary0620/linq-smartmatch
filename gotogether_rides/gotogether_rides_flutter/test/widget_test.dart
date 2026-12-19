// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gotogether_rides/screens/greetings_screen.dart';

void main() {
  testWidgets('greetings screen renders its initial state', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: GreetingsScreen()),
      ),
    );

    expect(find.text('No server response yet.'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
