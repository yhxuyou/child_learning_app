import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ModelManager {
  static const String modelName = 'gemma-4-e2b-it-litert-lm';
  static const int modelSizeMB = 1500; // 约1.5GB

  static Future<String> getModelPath() async {
    final appDir = await getApplicationDocumentsDirectory();
    return '${appDir.path}/models/$modelName';
  }

  static Future<bool> isModelInstalled() async {
    final modelPath = await getModelPath();
    final modelDir = Directory(modelPath);
    return modelDir.existsSync() && modelDir.listSync().isNotEmpty;
  }

  static Future<void> downloadModel(Function(int, int) onProgress) async {
    // 模拟模型下载
    // 实际实现应该从HuggingFace下载模型
    for (int i = 0; i <= 100; i += 10) {
      await Future.delayed(const Duration(milliseconds: 500));
      onProgress(i, 100);
    }

    // 模拟模型安装
    final modelPath = await getModelPath();
    final modelDir = Directory(modelPath);
    if (!modelDir.existsSync()) {
      modelDir.createSync(recursive: true);
    }

    // 创建一个占位文件表示模型已安装
    final placeholderFile = File('${modelDir.path}/model.placeholder');
    await placeholderFile.writeAsString('Model installed');
  }

  static Future<void> deleteModel() async {
    final modelPath = await getModelPath();
    final modelDir = Directory(modelPath);
    if (modelDir.existsSync()) {
      modelDir.deleteSync(recursive: true);
    }
  }

  static Future<int> getAvailableStorage() async {
    // 这里应该获取实际的可用存储
    // 暂时返回默认值
    return 10240; // 10GB
  }

  static bool hasEnoughStorage(int requiredMB) {
    // 这里应该检查实际的可用存储
    // 暂时返回true
    return true;
  }
}