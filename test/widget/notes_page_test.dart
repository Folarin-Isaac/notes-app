import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:notes_app/domain/entities/note.dart';
import 'package:notes_app/domain/entities/user.dart';
import 'package:notes_app/presentation/pages/notes_page.dart';
import 'package:notes_app/presentation/providers/auth_provider.dart';
import 'package:notes_app/presentation/providers/notes_provider.dart';

import '../unit/providers_test.mocks.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockNotesRepository mockNotesRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockNotesRepository = MockNotesRepository();
  });

  Widget createWidgetUnderTest() {
    return ProviderScope(
      overrides: [
        authProvider.overrideWith((ref) => AuthNotifier(mockAuthRepository)),
        notesProvider.overrideWith((ref) => NotesNotifier(mockNotesRepository)),
      ],
      child: const MaterialApp(
        home: NotesPage(),
      ),
    );
  }

  group('NotesPage Widget Tests', () {
    testWidgets('should display app bar with title and actions', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => const User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      ));
      when(mockNotesRepository.getNotes()).thenAnswer((_) async => []);

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();

      expect(find.text('My Notes'), findsOneWidget);
      expect(find.byIcon(Icons.info_outline), findsOneWidget);
      expect(find.byIcon(Icons.account_circle), findsOneWidget);
    });


    testWidgets('should display notes when loaded', (tester) async {
      final mockNotes = [
        Note(
          id: '1',
          title: 'Test Note 1',
          content: 'Test Content 1',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Note(
          id: '2',
          title: 'Test Note 2',
          content: 'Test Content 2',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => const User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      ));
      when(mockNotesRepository.getNotes()).thenAnswer((_) async => mockNotes);

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();
      await tester.pump();

      expect(find.text('Test Note 1'), findsOneWidget);
      expect(find.text('Test Note 2'), findsOneWidget);
      expect(find.text('Test Content 1'), findsOneWidget);
      expect(find.text('Test Content 2'), findsOneWidget);
    });

    testWidgets('should display empty state when no notes', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => const User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      ));
      when(mockNotesRepository.getNotes()).thenAnswer((_) async => []);

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();
      await tester.pump();

      expect(find.text('No notes found'), findsOneWidget);
      expect(find.text('Your notes will appear here once you create them.'), findsOneWidget);
    });

    testWidgets('should display error state when loading fails', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => const User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      ));
      when(mockNotesRepository.getNotes()).thenThrow(Exception('Network error'));

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();
      await tester.pump();

      expect(find.text('Error loading notes'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('should display floating action button', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => const User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      ));
      when(mockNotesRepository.getNotes()).thenAnswer((_) async => []);

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();

      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.text('Device Info'), findsOneWidget);
    });

    testWidgets('should show note detail dialog when tapped', (tester) async {
      final mockNote = Note(
        id: '1',
        title: 'Test Note',
        content: 'This is a test note content',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => const User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      ));
      when(mockNotesRepository.getNotes()).thenAnswer((_) async => [mockNote]);

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();
      await tester.pump();

      await tester.tap(find.text('Test Note'));
      await tester.pump();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('This is a test note content'), findsAtLeastNWidgets(1));
      expect(find.text('Close'), findsOneWidget);
    });
  });
}