import '../databases/hive_database.dart';

class UserConfigRepository {
  static const String KEY_FIRST_LAUNCH = 'first_launch';
  static const String KEY_LEARNING_DURATION = 'learning_duration';
  static const String KEY_PARENT_PASSWORD = 'parent_password';
  static const String KEY_MODULES_ENABLED = 'modules_enabled';

  static Future<bool> isFirstLaunch() async {
    final box = HiveDatabase.getUserConfigBox();
    return box.get(KEY_FIRST_LAUNCH, defaultValue: true);
  }

  static Future<void> setFirstLaunch(bool value) async {
    final box = HiveDatabase.getUserConfigBox();
    await box.put(KEY_FIRST_LAUNCH, value);
  }

  static Future<int> getLearningDuration() async {
    final box = HiveDatabase.getUserConfigBox();
    return box.get(KEY_LEARNING_DURATION, defaultValue: 30); // 默认30分钟
  }

  static Future<void> setLearningDuration(int minutes) async {
    final box = HiveDatabase.getUserConfigBox();
    await box.put(KEY_LEARNING_DURATION, minutes);
  }

  static Future<String> getParentPassword() async {
    final box = HiveDatabase.getUserConfigBox();
    return box.get(KEY_PARENT_PASSWORD, defaultValue: '123456'); // 默认密码
  }

  static Future<void> setParentPassword(String password) async {
    final box = HiveDatabase.getUserConfigBox();
    await box.put(KEY_PARENT_PASSWORD, password);
  }

  static Future<Map<String, bool>> getModulesEnabled() async {
    final box = HiveDatabase.getUserConfigBox();
    final modules = box.get(KEY_MODULES_ENABLED, defaultValue: {
      'character': true,
      'pinyin': true,
      'english': true,
      'animal': true,
      'ai_companion': true,
    });
    return Map<String, bool>.from(modules);
  }

  static Future<void> setModuleEnabled(String module, bool enabled) async {
    final box = HiveDatabase.getUserConfigBox();
    final modules = await getModulesEnabled();
    modules[module] = enabled;
    await box.put(KEY_MODULES_ENABLED, modules);
  }
}