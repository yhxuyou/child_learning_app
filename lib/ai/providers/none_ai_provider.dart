import 'dart:async';
import 'dart:typed_data';
import '../core/ai_provider.dart';

class NoneAIProvider implements AIProvider {
  @override
  Future<bool> isAvailable() async {
    return false;
  }

  @override
  String get providerName => 'No AI';

  @override
  AIProviderType get providerType => AIProviderType.none;

  @override
  Stream<String> chatStream(List<ChatMessage> messages, {AIConfig? config}) {
    final controller = StreamController<String>();
    controller.add('AI功能未配置');
    controller.close();
    return controller.stream;
  }

  @override
  Future<String> chat(List<ChatMessage> messages, {AIConfig? config}) async {
    return 'AI功能未配置';
  }

  @override
  Future<String> analyzeImage(Uint8List imageData, String prompt) async {
    return 'AI功能未配置';
  }

  @override
  Future<String> transcribeAudio(Uint8List audioData) async {
    return 'AI功能未配置';
  }

  @override
  Future<PronunciationResult> evaluatePronunciation(
    Uint8List audioData, String expectedText) async {
    return PronunciationResult(
      accuracy: 0.0,
      fluency: 0.0,
      completeness: 0.0,
      suggestions: ['AI功能未配置'],
    );
  }

  @override
  Future<void> dispose() async {
    // 无需释放资源
  }
}