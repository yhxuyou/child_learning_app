import 'package:flutter_tts/flutter_tts.dart';

class TTSProvider {
  static final FlutterTts _flutterTts = FlutterTts();
  static bool _isInitialized = false;

  static Future<void> initialize() async {
    if (!_isInitialized) {
      // 设置语言为中文
      await _flutterTts.setLanguage('zh-CN');
      // 设置语音速度
      await _flutterTts.setSpeechRate(0.8);
      // 设置音量
      await _flutterTts.setVolume(1.0);
      // 设置音调
      await _flutterTts.setPitch(1.0);
      _isInitialized = true;
    }
  }

  static Future<void> speak(String text) async {
    await initialize();
    await _flutterTts.speak(text);
  }

  static Future<void> stop() async {
    await _flutterTts.stop();
  }

  static Future<void> setLanguage(String language) async {
    await initialize();
    await _flutterTts.setLanguage(language);
  }

  static Future<void> setSpeechRate(double rate) async {
    await initialize();
    await _flutterTts.setSpeechRate(rate);
  }

  static Future<List<String>> getAvailableLanguages() async {
    await initialize();
    return await _flutterTts.getLanguages();
  }
}
