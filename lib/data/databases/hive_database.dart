import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class HiveDatabase {
  static const String USER_CONFIG_BOX = 'user_config';
  static const String AI_CONFIG_BOX = 'ai_config';
  static const String DEVICE_CACHE_BOX = 'device_cache';

  static Future<void> initialize() async {
    final appDir = await getApplicationDocumentsDirectory();
    Hive.init(appDir.path);

    // 打开必要的box
    await Hive.openBox(USER_CONFIG_BOX);
    await Hive.openBox(AI_CONFIG_BOX);
    await Hive.openBox(DEVICE_CACHE_BOX);
  }

  static Box<dynamic> getUserConfigBox() {
    return Hive.box(USER_CONFIG_BOX);
  }

  static Box<dynamic> getAIConfigBox() {
    return Hive.box(AI_CONFIG_BOX);
  }

  static Box<dynamic> getDeviceCacheBox() {
    return Hive.box(DEVICE_CACHE_BOX);
  }

  static Future<void> clear() async {
    await Hive.deleteBoxFromDisk(USER_CONFIG_BOX);
    await Hive.deleteBoxFromDisk(AI_CONFIG_BOX);
    await Hive.deleteBoxFromDisk(DEVICE_CACHE_BOX);
  }
}