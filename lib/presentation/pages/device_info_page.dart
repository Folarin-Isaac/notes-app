import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/utils/device_utils.dart';
import '../../domain/entities/device_info.dart';
import '../providers/device_info_provider.dart';
import '../widgets/device_info_card.dart';

class DeviceInfoPage extends ConsumerStatefulWidget {
  const DeviceInfoPage({super.key});

  @override
  ConsumerState<DeviceInfoPage> createState() => _DeviceInfoPageState();
}

class _DeviceInfoPageState extends ConsumerState<DeviceInfoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(deviceInfoProvider.notifier).fetchDeviceInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    final deviceInfoState = ref.watch(deviceInfoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Device Information',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(deviceInfoProvider.notifier).fetchDeviceInfo();
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _buildBody(deviceInfoState),
    );
  }

  Widget _buildBody(DeviceInfoState deviceInfoState) {
    if (deviceInfoState.isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Retrieving device information...'),
          ],
        ),
      );
    }

    if (deviceInfoState.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red[300],
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading device info',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                deviceInfoState.error!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(deviceInfoProvider.notifier).fetchDeviceInfo();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (deviceInfoState.deviceInfo == null) {
      return const Center(
        child: Text('No device information available'),
      );
    }

    return _buildDeviceInfo(deviceInfoState.deviceInfo!);
  }

  Widget _buildDeviceInfo(DeviceInfo deviceInfo) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                    child: Icon(
                      DeviceUtils.getPlatformIcon(deviceInfo.platform),
                      size: 40,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    deviceInfo.deviceModel,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    deviceInfo.platform,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          DeviceInfoCard(
            title: 'Operating System',
            value: deviceInfo.osVersion,
            icon: Icons.settings,
            color: Colors.blue,
          ),
          const SizedBox(height: 12),
          DeviceInfoCard(
            title: 'Battery Level',
            value: '${deviceInfo.batteryLevel}%',
            icon: Icons.battery_full,
            color: DeviceUtils.getBatteryColor(deviceInfo.batteryLevel),
          ),
          const SizedBox(height: 12),
          DeviceInfoCard(
            title: 'Platform',
            value: deviceInfo.platform,
            icon: DeviceUtils.getPlatformIcon(deviceInfo.platform),
            color: Colors.purple,
          ),
          const SizedBox(height: 12),
          DeviceInfoCard(
            title: 'Device Model',
            value: deviceInfo.deviceModel,
            icon: Icons.phone_android,
            color: Colors.green,
          ),
          const SizedBox(height: 24),
          Card(
            color: Colors.amber[50],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.amber[800],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'This information is retrieved directly from native platform code using MethodChannel.',
                      style: TextStyle(
                        color: Colors.amber[800],
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}