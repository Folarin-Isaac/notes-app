import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../data/datasources/auth_datasource.dart';
import '../../data/datasources/notes_datasource.dart';
import '../../data/datasources/device_info_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/notes_repository_impl.dart';
import '../../data/repositories/device_info_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/notes_repository.dart';
import '../../domain/repositories/device_info_repository.dart';

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  return AuthDataSourceImpl(ref.watch(secureStorageServiceProvider));
});

final notesDataSourceProvider = Provider<NotesDataSource>((ref) {
  return NotesDataSourceImpl();
});

final deviceInfoDataSourceProvider = Provider<DeviceInfoDataSource>((ref) {
  return DeviceInfoDataSourceImpl();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authDataSourceProvider));
});

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return NotesRepositoryImpl(ref.watch(notesDataSourceProvider));
});

final deviceInfoRepositoryProvider = Provider<DeviceInfoRepository>((ref) {
  return DeviceInfoRepositoryImpl(ref.watch(deviceInfoDataSourceProvider));
});