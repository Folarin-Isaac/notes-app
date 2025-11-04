import 'package:flutter/material.dart';

class DeviceUtils {
  static IconData getPlatformIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'android':
        return Icons.android;
      case 'ios':
        return Icons.phone_iphone;
      default:
        return Icons.device_unknown;
    }
  }

  static Color getBatteryColor(int batteryLevel) {
    if (batteryLevel >= 80) return Colors.green;
    if (batteryLevel >= 50) return Colors.orange;
    if (batteryLevel >= 20) return Colors.amber;
    return Colors.red;
  }
}