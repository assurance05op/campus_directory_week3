// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:campus_directory_week3/main.dart';

void main() {
  testWidgets('Campus Directory smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CampusDirectoryApp());

    // Verify that the welcome message is displayed.
    expect(find.text('Welcome to VVU Directory'), findsOneWidget);

    // Verify that the View Departments button is displayed.
    expect(find.text('View Departments'), findsOneWidget);
  });
}
