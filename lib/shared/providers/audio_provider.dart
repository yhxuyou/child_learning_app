import 'dart:typed_data';
import './tts_provider.dart';
import './asr_provider.dart';

class AudioProvider {
  // TTS相关方法
  static Future<void> speak(String text, {String? language}) async {
    if (language != null) {
      await TTSProvider.setLanguage(language);
    }
    await TTSProvider.speak(text);
  }

  static Future<void> stopSpeaking() async {
    await TTSProvider.stop();
  }

  // ASR相关方法
  static Future<bool> hasRecordingPermission() async {
    return await ASRProvider.hasPermission();
  }

  static Future<void> startRecording() async {
    await ASRProvider.startRecording();
  }

  static Future<Uint8List?> stopRecording() async {
    return await ASRProvider.stopRecording();
  }

  static Future<Uint8List?> recordForDuration(Duration duration) async {
    return await ASRProvider.recordForDuration(duration);
  }

  static bool isRecording() {
    return ASRProvider.isRecording();
  }

  // 综合方法
  static Future<String?> recordAndTranscribe() async {
    // 录制5秒音频
    final audioData = await recordForDuration(const Duration(seconds: 5));
    if (audioData == null) return null;

    // 这里应该调用AIProvider的transcribeAudio方法
    // 暂时返回模拟结果
    return '你好，我在学习英语';
  }

  static Future<void> speakAndRecord(String prompt) async {
    // 先播放提示
    await speak(prompt);
    // 等待播放完成
    await Future.delayed(const Duration(seconds: 2));
    // 开始录音
    await startRecording();
  }
}