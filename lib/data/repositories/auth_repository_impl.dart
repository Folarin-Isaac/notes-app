import '../../core/errors/auth_exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _authDataSource;

  AuthRepositoryImpl(this._authDataSource);

  @override
  Future<String?> login(String email, String password) async {
    try {
      return await _authDataSource.login(email, password);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw const NetworkException();
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _authDataSource.logout();
    } catch (e) {
      throw Exception('Logout failed: ${e.toString()}');
    }
  }

  @override
  Future<String?> getStoredToken() async {
    try {
      return await _authDataSource.getStoredToken();
    } catch (e) {
      throw Exception('Failed to get stored token: ${e.toString()}');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final token = await _authDataSource.getStoredToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final userModel = await _authDataSource.getCurrentUser();
      return userModel?.toEntity();
    } catch (e) {
      throw Exception('Failed to get current user: ${e.toString()}');
    }
  }
}