// This is a basic Flutter widget test for the NotesApp.
//
// This test verifies that our app initializes properly and displays
// the login screen for unauthenticated users.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:notes_app/main.dart';

void main() {
  testWidgets('NotesApp initializes and shows login screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: NotesApp()));
    
    // Wait for all async operations to complete
    await tester.pumpAndSettle();

    // Verify that we see the login screen elements
    expect(find.text('Secure Notes'), findsOneWidget);
    expect(find.text('Please sign in to continue'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });
}
