import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:notes_app/core/constants/app_constants.dart';
import 'package:notes_app/presentation/pages/login_page.dart';
import 'package:notes_app/presentation/providers/auth_provider.dart';

import '../unit/providers_test.mocks.dart';

void main() {
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
  });

  Widget createWidgetUnderTest() {
    return ProviderScope(
      overrides: [
        authProvider.overrideWith((ref) => AuthNotifier(mockAuthRepository)),
      ],
      child: const MaterialApp(
        home: LoginPage(),
      ),
    );
  }

  group('LoginPage Widget Tests', () {
    testWidgets('should display all UI elements', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text('Please sign in to continue'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Log In'), findsOneWidget);
      expect(find.text('Demo Credentials:'), findsOneWidget);
      expect(find.text('Email: ${AppConstants.validEmail}'), findsOneWidget);
      expect(find.text('Password: ${AppConstants.validPassword}'), findsOneWidget);
    });

    testWidgets('should validate email field', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      await tester.pumpWidget(createWidgetUnderTest());

      final loginButton = find.text('Log In');
      await tester.tap(loginButton);
      await tester.pump();

      expect(find.text('Please enter your email'), findsOneWidget);
    });

    testWidgets('should validate password field', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      await tester.enterText(emailField, 'test@example.com');

      final loginButton = find.text('Log In');
      await tester.tap(loginButton);
      await tester.pump();

      expect(find.text('Please enter your password'), findsOneWidget);
    });

    testWidgets('should validate email format', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      await tester.enterText(emailField, 'invalid-email');

      final loginButton = find.text('Log In');
      await tester.tap(loginButton);
      await tester.pump();

      expect(find.text('Please enter a valid email'), findsOneWidget);
    });

    testWidgets('should attempt login with valid credentials', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);
      when(mockAuthRepository.login(any, any))
          .thenAnswer((_) async => AppConstants.mockToken);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => null);

      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;

      await tester.enterText(emailField, AppConstants.validEmail);
      await tester.enterText(passwordField, AppConstants.validPassword);

      final loginButton = find.text('Log In');
      await tester.tap(loginButton);
      await tester.pumpAndSettle();

      verify(mockAuthRepository.login(AppConstants.validEmail, AppConstants.validPassword));
    });

    testWidgets('should toggle password visibility', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      await tester.pumpWidget(createWidgetUnderTest());

      // Find the visibility toggle button
      final visibilityToggle = find.byIcon(Icons.visibility_outlined);
      expect(visibilityToggle, findsOneWidget);

      // Tap to toggle visibility
      await tester.tap(visibilityToggle);
      await tester.pump();

      // Check that the icon changed to visibility_off
      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    });

    testWidgets('should handle login button interaction', (tester) async {
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);
      when(mockAuthRepository.login(any, any))
          .thenAnswer((_) async => AppConstants.mockToken);
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => null);

      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;

      await tester.enterText(emailField, AppConstants.validEmail);
      await tester.enterText(passwordField, AppConstants.validPassword);

      final loginButton = find.text('Log In');
      expect(loginButton, findsOneWidget);
      
      await tester.tap(loginButton);
      await tester.pumpAndSettle();

      verify(mockAuthRepository.login(AppConstants.validEmail, AppConstants.validPassword));
    });
  });
}