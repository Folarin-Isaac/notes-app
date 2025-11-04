import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:notes_app/core/constants/app_constants.dart';
import 'package:notes_app/domain/entities/note.dart';
import 'package:notes_app/domain/entities/user.dart';
import 'package:notes_app/domain/repositories/auth_repository.dart';
import 'package:notes_app/domain/repositories/notes_repository.dart';
import 'package:notes_app/presentation/providers/auth_provider.dart';
import 'package:notes_app/presentation/providers/notes_provider.dart';

import 'providers_test.mocks.dart';

@GenerateMocks([AuthRepository, NotesRepository])
void main() {
  late MockAuthRepository mockAuthRepository;
  late MockNotesRepository mockNotesRepository;
  late ProviderContainer container;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockNotesRepository = MockNotesRepository();
    container = ProviderContainer(
      overrides: [
        authProvider.overrideWith((ref) => AuthNotifier(mockAuthRepository)),
        notesProvider.overrideWith((ref) => NotesNotifier(mockNotesRepository)),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('AuthProvider', () {
    test('initial state should be unauthenticated', () {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      final state = container.read(authProvider);

      expect(state.isAuthenticated, false);
      expect(state.isLoading, false);
      expect(state.user, null);
      expect(state.error, null);
    });

    test('should update state on successful login', () async {
      const mockUser = User(
        id: 'user_123',
        email: AppConstants.validEmail,
        name: 'Test User',
      );

      when(mockAuthRepository.login(any, any))
          .thenAnswer((_) async => AppConstants.mockToken);
      when(mockAuthRepository.getCurrentUser())
          .thenAnswer((_) async => mockUser);

      final notifier = container.read(authProvider.notifier);
      await notifier.login(AppConstants.validEmail, AppConstants.validPassword);

      final state = container.read(authProvider);

      expect(state.isAuthenticated, true);
      expect(state.isLoading, false);
      expect(state.user, mockUser);
      expect(state.error, null);
    });

    test('should update state on login failure', () async {
      when(mockAuthRepository.login(any, any))
          .thenThrow(Exception('Invalid credentials'));

      final notifier = container.read(authProvider.notifier);
      await notifier.login('invalid@email.com', 'wrongpassword');

      final state = container.read(authProvider);

      expect(state.isAuthenticated, false);
      expect(state.isLoading, false);
      expect(state.user, null);
      expect(state.error, isNotNull);
    });

    test('should clear state on logout', () async {
      when(mockAuthRepository.logout()).thenAnswer((_) async {});

      final notifier = container.read(authProvider.notifier);
      await notifier.logout();

      final state = container.read(authProvider);

      expect(state.isAuthenticated, false);
      expect(state.isLoading, false);
      expect(state.user, null);
      expect(state.error, null);
    });
  });

  group('NotesProvider', () {
    test('initial state should be empty', () {
      final state = container.read(notesProvider);

      expect(state.notes, isEmpty);
      expect(state.isLoading, false);
      expect(state.error, null);
    });

    test('should update state on successful fetch', () async {
      final mockNotes = [
        Note(
          id: '1',
          title: 'Test Note',
          content: 'Test Content',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

      when(mockNotesRepository.getNotes()).thenAnswer((_) async => mockNotes);

      final notifier = container.read(notesProvider.notifier);
      await notifier.fetchNotes();

      final state = container.read(notesProvider);

      expect(state.notes, mockNotes);
      expect(state.isLoading, false);
      expect(state.error, null);
    });

    test('should update state on fetch failure', () async {
      when(mockNotesRepository.getNotes())
          .thenThrow(Exception('Network error'));

      final notifier = container.read(notesProvider.notifier);
      await notifier.fetchNotes();

      final state = container.read(notesProvider);

      expect(state.notes, isEmpty);
      expect(state.isLoading, false);
      expect(state.error, isNotNull);
    });
  });
}