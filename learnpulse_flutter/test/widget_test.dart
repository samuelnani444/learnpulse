// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnpulse/screens/greetings_screen.dart';

void main() {
  testWidgets('ResultDisplay shows placeholder when empty', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResultDisplay(),
        ),
      ),
    );

    expect(find.text('No server response yet.'), findsOneWidget);
  });

  testWidgets('ResultDisplay shows server result message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResultDisplay(resultMessage: 'Hello Bob'),
        ),
      ),
    );

    expect(find.text('Hello Bob'), findsOneWidget);
  });

  testWidgets('ResultDisplay shows error message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResultDisplay(errorMessage: 'Unauthorized'),
        ),
      ),
    );

    expect(find.text('Unauthorized'), findsOneWidget);
  });
}
