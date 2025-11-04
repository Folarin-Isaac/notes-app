import 'dart:convert';
import '../../core/constants/app_constants.dart';
import '../../core/errors/auth_exceptions.dart';
import '../../core/storage/secure_storage_service.dart';
import '../models/user_model.dart';

abstract class AuthDataSource {
  Future<String> login(String email, String password);
  Future<void> logout();
  Future<String?> getStoredToken();
  Future<UserModel?> getCurrentUser();
}

class AuthDataSourceImpl implements AuthDataSource {
  final SecureStorageService _secureStorage;

  AuthDataSourceImpl(this._secureStorage);

  @override
  Future<String> login(String email, String password) async {
    try {
      await Future.delayed(const Duration(milliseconds: AppConstants.networkDelay));
      
      if (email == AppConstants.validEmail && password == AppConstants.validPassword) {
        await _secureStorage.store(AppConstants.tokenKey, AppConstants.mockToken);
        
        final mockUser = UserModel(
          id: 'user_123',
          email: email,
          name: 'Test User',
        );
        await _secureStorage.store(AppConstants.userKey, jsonEncode(mockUser.toJson()));
        
        return AppConstants.mockToken;
      } else {
        throw const InvalidCredentialsException();
      }
    } catch (e) {
      if (e is InvalidCredentialsException) {
        rethrow;
      }
      throw const NetworkException();
    }
  }

  @override
  Future<void> logout() async {
    await _secureStorage.delete(AppConstants.tokenKey);
    await _secureStorage.delete(AppConstants.userKey);
  }

  @override
  Future<String?> getStoredToken() async {
    return await _secureStorage.retrieve(AppConstants.tokenKey);
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final userJson = await _secureStorage.retrieve(AppConstants.userKey);
    if (userJson != null) {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userMap);
    }
    return null;
  }
}