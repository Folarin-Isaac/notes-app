import '../../domain/entities/device_info.dart';
import '../../domain/repositories/device_info_repository.dart';
import '../datasources/device_info_datasource.dart';

class DeviceInfoRepositoryImpl implements DeviceInfoRepository {
  final DeviceInfoDataSource _deviceInfoDataSource;

  DeviceInfoRepositoryImpl(this._deviceInfoDataSource);

  @override
  Future<DeviceInfo> getDeviceInfo() async {
    try {
      final deviceInfoModel = await _deviceInfoDataSource.getDeviceInfo();
      return deviceInfoModel.toEntity();
    } catch (e) {
      throw Exception('Failed to get device info: ${e.toString()}');
    }
  }
}