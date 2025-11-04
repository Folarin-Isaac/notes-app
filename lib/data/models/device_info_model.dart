import '../../domain/entities/device_info.dart';

class DeviceInfoModel extends DeviceInfo {
  const DeviceInfoModel({
    required super.deviceModel,
    required super.osVersion,
    required super.batteryLevel,
    required super.platform,
  });

  factory DeviceInfoModel.fromMap(Map<String, dynamic> map) {
    return DeviceInfoModel(
      deviceModel: map['deviceModel'] as String,
      osVersion: map['osVersion'] as String,
      batteryLevel: map['batteryLevel'] as int,
      platform: map['platform'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'deviceModel': deviceModel,
      'osVersion': osVersion,
      'batteryLevel': batteryLevel,
      'platform': platform,
    };
  }

  DeviceInfo toEntity() {
    return DeviceInfo(
      deviceModel: deviceModel,
      osVersion: osVersion,
      batteryLevel: batteryLevel,
      platform: platform,
    );
  }
}