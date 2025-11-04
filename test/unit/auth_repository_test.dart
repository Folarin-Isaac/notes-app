import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:notes_app/core/constants/app_constants.dart';
import 'package:notes_app/core/errors/auth_exceptions.dart';
import 'package:notes_app/core/storage/secure_storage_service.dart';
import 'package:notes_app/data/datasources/auth_datasource.dart';
import 'package:notes_app/data/repositories/auth_repository_impl.dart';

import 'auth_repository_test.mocks.dart';

@GenerateMocks([SecureStorageService])
void main() {
  late AuthRepositoryImpl authRepository;
  late MockSecureStorageService mockSecureStorage;
  late AuthDataSourceImpl authDataSource;

  setUp(() {
    mockSecureStorage = MockSecureStorageService();
    authDataSource = AuthDataSourceImpl(mockSecureStorage);
    authRepository = AuthRepositoryImpl(authDataSource);
  });

  group('AuthRepository', () {
    group('login', () {
      test('should return token on successful login', () async {
        when(mockSecureStorage.store(any, any)).thenAnswer((_) async {});

        final result = await authRepository.login(
          AppConstants.validEmail,
          AppConstants.validPassword,
        );

        expect(result, AppConstants.mockToken);
        verify(mockSecureStorage.store(AppConstants.tokenKey, AppConstants.mockToken));
        verify(mockSecureStorage.store(AppConstants.userKey, any));
      });

      test('should throw InvalidCredentialsException on invalid credentials', () async {
        expect(
          () => authRepository.login('invalid@email.com', 'wrongpassword'),
          throwsA(isA<InvalidCredentialsException>()),
        );
      });
    });

    group('logout', () {
      test('should clear stored data on logout', () async {
        when(mockSecureStorage.delete(any)).thenAnswer((_) async {});

        await authRepository.logout();

        verify(mockSecureStorage.delete(AppConstants.tokenKey));
        verify(mockSecureStorage.delete(AppConstants.userKey));
      });
    });

    group('isLoggedIn', () {
      test('should return true when token exists', () async {
        when(mockSecureStorage.retrieve(AppConstants.tokenKey))
            .thenAnswer((_) async => AppConstants.mockToken);

        final result = await authRepository.isLoggedIn();

        expect(result, true);
      });

      test('should return false when no token exists', () async {
        when(mockSecureStorage.retrieve(AppConstants.tokenKey))
            .thenAnswer((_) async => null);

        final result = await authRepository.isLoggedIn();

        expect(result, false);
      });
    });

    group('getStoredToken', () {
      test('should return stored token', () async {
        when(mockSecureStorage.retrieve(AppConstants.tokenKey))
            .thenAnswer((_) async => AppConstants.mockToken);

        final result = await authRepository.getStoredToken();

        expect(result, AppConstants.mockToken);
      });

      test('should return null when no token stored', () async {
        when(mockSecureStorage.retrieve(AppConstants.tokenKey))
            .thenAnswer((_) async => null);

        final result = await authRepository.getStoredToken();

        expect(result, null);
      });
    });
  });
}