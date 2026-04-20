import 'dart:typed_data';

/// AI提供者类型
enum AIProviderType {
  local, // 本地模型
  cloud, // 云端API
  none, // 无AI
}

/// 聊天消息
typedef ChatMessage = Map<String, String>;

/// AI配置
class AIConfig {
  final double temperature; // 温度参数
  final int maxTokens; // 最大Token数
  final String? systemPrompt; // 系统提示词

  AIConfig({
    this.temperature = 0.7,
    this.maxTokens = 512,
    this.systemPrompt,
  });
}

/// 发音评估结果
class PronunciationResult {
  final double accuracy; // 准确率
  final double fluency; // 流利度
  final double completeness; // 完整度
  final List<String> suggestions; // 建议

  PronunciationResult({
    required this.accuracy,
    required this.fluency,
    required this.completeness,
    required this.suggestions,
  });
}

/// AI能力抽象接口 —— 上层业务只依赖此接口
abstract class AIProvider {
  Future<bool> isAvailable();
  String get providerName;
  AIProviderType get providerType;

  /// 文本对话（流式）
  Stream<String> chatStream(List<ChatMessage> messages, {AIConfig? config});

  /// 文本对话（非流式）
  Future<String> chat(List<ChatMessage> messages, {AIConfig? config});

  /// 图像理解
  Future<String> analyzeImage(Uint8List imageData, String prompt);

  /// 语音识别
  Future<String> transcribeAudio(Uint8List audioData);

  /// 发音评估
  Future<PronunciationResult> evaluatePronunciation(
    Uint8List audioData, String expectedText);

  Future<void> dispose();
}
