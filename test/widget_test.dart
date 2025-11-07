// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:team2/controllers/todo_provider.dart';
import 'package:team2/views/main_view.dart';

void main() {
  testWidgets('MainView displays calendar and todo list', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => TodoProvider(),
        child: const MaterialApp(
          home: MainView(),
        ),
      ),
    );

    await tester.pumpAndSettle(); // Wait for animations and async operations

    // Verify that the calendar is displayed.
    expect(find.text('ToDo Calendar'), findsOneWidget);


    // Verify that the FloatingActionButton is displayed.
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
