import '../core/ai_provider.dart';
import './local_ai_provider.dart';
import './none_ai_provider.dart';
import '../model_management/device_checker.dart';
import '../model_management/model_manager.dart';

class AIProviderFactory {
  static Future<AIProvider> create() async {
    final device = await DeviceChecker.check();
    
    // 检查设备是否支持本地模型
    if (device.canRunLocalModel && await ModelManager.isModelInstalled()) {
      final localAI = LocalAIProvider();
      await localAI.initialize();
      return localAI;
    }
    
    // 其他情况返回无AI提供者
    return NoneAIProvider();
  }

  static Future<AIProvider> createLocalAI() async {
    final localAI = LocalAIProvider();
    await localAI.initialize();
    return localAI;
  }

  static AIProvider createNoneAI() {
    return NoneAIProvider();
  }
}