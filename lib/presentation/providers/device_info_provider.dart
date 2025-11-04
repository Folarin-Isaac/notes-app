import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/device_info.dart';
import '../../domain/repositories/device_info_repository.dart';
import 'providers.dart';

class DeviceInfoState {
  final bool isLoading;
  final DeviceInfo? deviceInfo;
  final String? error;

  const DeviceInfoState({
    this.isLoading = false,
    this.deviceInfo,
    this.error,
  });

  DeviceInfoState copyWith({
    bool? isLoading,
    DeviceInfo? deviceInfo,
    String? error,
  }) {
    return DeviceInfoState(
      isLoading: isLoading ?? this.isLoading,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      error: error,
    );
  }
}

class DeviceInfoNotifier extends StateNotifier<DeviceInfoState> {
  final DeviceInfoRepository _deviceInfoRepository;

  DeviceInfoNotifier(this._deviceInfoRepository) : super(const DeviceInfoState());

  Future<void> fetchDeviceInfo() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final deviceInfo = await _deviceInfoRepository.getDeviceInfo();
      state = state.copyWith(
        isLoading: false,
        deviceInfo: deviceInfo,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final deviceInfoProvider = StateNotifierProvider<DeviceInfoNotifier, DeviceInfoState>((ref) {
  return DeviceInfoNotifier(ref.watch(deviceInfoRepositoryProvider));
});