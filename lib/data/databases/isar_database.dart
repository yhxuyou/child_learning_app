import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

// 汉字模型
@collection
class Character {
  Id id = Isar.autoIncrement;
  late String char;
  late String pinyin;
  late int strokes;
  late String meaning;
  late List<String> examples;
  late int level;
}

// 拼音模型
@collection
class Pinyin {
  Id id = Isar.autoIncrement;
  late String type;
  late String symbol;
  late String pronunciation;
  late List<String> examples;
}

// 英文单词模型
@collection
class EnglishWord {
  Id id = Isar.autoIncrement;
  late String word;
  late String phonetic;
  late String meaningCn;
  late String? image;
  late String category;
  late int level;
}

// 动物模型
@collection
class Animal {
  Id id = Isar.autoIncrement;
  late String name;
  late String category;
  late String habitat;
  late String diet;
  late String description;
  late String? image;
  late String? sound;
}

// 学习进度模型
@collection
class LearningProgress {
  Id id = Isar.autoIncrement;
  late String module;
  late String itemId;
  late double score;
  late int practiceCount;
  late bool mastered;
}

// 练习记录模型
@collection
class PracticeRecord {
  Id id = Isar.autoIncrement;
  late String module;
  late String itemId;
  late String type;
  late bool result;
  late int duration;
  late DateTime createdAt;
}

// 复习计划模型
@collection
class ReviewSchedule {
  Id id = Isar.autoIncrement;
  late String moduleId;
  late String itemId;
  late DateTime nextReviewAt;
  late int interval;
  late double easeFactor;
}

// 成就模型
@collection
class Achievement {
  Id id = Isar.autoIncrement;
  late String type;
  late String name;
  late String description;
  late DateTime? unlockedAt;
  late String? icon;
}

class IsarDatabase {
  static Isar? _isar;

  static Future<void> initialize() async {
    final appDir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [
        CharacterSchema,
        PinyinSchema,
        EnglishWordSchema,
        AnimalSchema,
        LearningProgressSchema,
        PracticeRecordSchema,
        ReviewScheduleSchema,
        AchievementSchema,
      ],
      directory: appDir.path,
    );
  }

  static Isar get instance {
    if (_isar == null) {
      throw Exception('Isar database not initialized');
    }
    return _isar!;
  }

  static Future<void> clear() async {
    if (_isar != null) {
      await _isar!.clear();
    }
  }
}