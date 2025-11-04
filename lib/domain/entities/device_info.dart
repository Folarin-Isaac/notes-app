class DeviceInfo {
  final String deviceModel;
  final String osVersion;
  final int batteryLevel;
  final String platform;

  const DeviceInfo({
    required this.deviceModel,
    required this.osVersion,
    required this.batteryLevel,
    required this.platform,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DeviceInfo &&
        other.deviceModel == deviceModel &&
        other.osVersion == osVersion &&
        other.batteryLevel == batteryLevel &&
        other.platform == platform;
  }

  @override
  int get hashCode {
    return deviceModel.hashCode ^
        osVersion.hashCode ^
        batteryLevel.hashCode ^
        platform.hashCode;
  }

  @override
  String toString() {
    return 'DeviceInfo(deviceModel: $deviceModel, osVersion: $osVersion, batteryLevel: $batteryLevel, platform: $platform)';
  }
}