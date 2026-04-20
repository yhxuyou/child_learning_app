import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

/// 设备等级
enum DeviceTier {
  high(8192), // 8GB+ RAM
  medium(6144), // 6-8GB RAM
  low(0); // <6GB RAM

  final int minRamMB;
  const DeviceTier(this.minRamMB);
}

/// 设备能力
class DeviceCapability {
  final DeviceTier tier;
  final int totalRamMB;
  final int availableStorageMB;
  final String cpuArchitecture;
  final int androidSdkVersion;

  bool get canRunLocalModel =>
      totalRamMB >= 6144 && androidSdkVersion >= 31;

  DeviceCapability({
    required this.tier,
    required this.totalRamMB,
    required this.availableStorageMB,
    required this.cpuArchitecture,
    required this.androidSdkVersion,
  });
}

/// 设备检测工具
class DeviceChecker {
  static Future<DeviceCapability> check() async {
    final deviceInfo = DeviceInfoPlugin();
    int totalRamMB = 4096; // 默认4GB
    int availableStorageMB = 10240; // 默认10GB
    String cpuArchitecture = 'unknown';
    int androidSdkVersion = 30;

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        totalRamMB = _getRamFromBuild(androidInfo);
        availableStorageMB = await _getAvailableStorage();
        cpuArchitecture = androidInfo.supportedAbis.first;
        androidSdkVersion = androidInfo.version.sdkInt;
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        totalRamMB = _getIosRam(iosInfo.model);
        availableStorageMB = await _getAvailableStorage();
        cpuArchitecture = 'arm64';
      }
    } catch (e) {
      // 错误时使用默认值
    }

    final tier = totalRamMB >= 8192 ? DeviceTier.high
        : totalRamMB >= 6144 ? DeviceTier.medium : DeviceTier.low;

    return DeviceCapability(
      tier: tier,
      totalRamMB: totalRamMB,
      availableStorageMB: availableStorageMB,
      cpuArchitecture: cpuArchitecture,
      androidSdkVersion: androidSdkVersion,
    );
  }

  static int _getRamFromBuild(dynamic androidInfo) {
    // 这里应该根据实际的Android构建信息获取RAM
    // 暂时返回默认值
    return 6144;
  }

  static int _getIosRam(String model) {
    // 根据iOS设备型号估算RAM
    // 暂时返回默认值
    return 6144;
  }

  static Future<int> _getAvailableStorage() async {
    // 这里应该获取实际的可用存储
    // 暂时返回默认值
    return 10240;
  }
}