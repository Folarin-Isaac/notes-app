import 'package:flutter/services.dart';
import '../models/device_info_model.dart';

abstract class DeviceInfoDataSource {
  Future<DeviceInfoModel> getDeviceInfo();
}

class DeviceInfoDataSourceImpl implements DeviceInfoDataSource {
  static const MethodChannel _channel = MethodChannel('device_info');

  @override
  Future<DeviceInfoModel> getDeviceInfo() async {
    try {
      final Map<dynamic, dynamic> result = await _channel.invokeMethod('getDeviceInfo');
      
      return DeviceInfoModel.fromMap({
        'deviceModel': result['deviceModel'] as String,
        'osVersion': result['osVersion'] as String,
        'batteryLevel': result['batteryLevel'] as int,
        'platform': result['platform'] as String,
      });
    } on PlatformException catch (e) {
      throw Exception('Failed to get device info: ${e.message}');
    }
  }
}