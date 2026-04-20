import 'dart:async';
import 'dart:typed_data';
import 'package:record/record.dart';

class ASRProvider {
  static final Record _audioRecorder = Record();
  static bool _isRecording = false;

  static Future<bool> hasPermission() async {
    final status = await _audioRecorder.hasPermission();
    return status == PermissionStatus.granted;
  }

  static Future<void> startRecording() async {
    if (!_isRecording) {
      await _audioRecorder.start();
      _isRecording = true;
    }
  }

  static Future<Uint8List?> stopRecording() async {
    if (_isRecording) {
      final path = await _audioRecorder.stop();
      _isRecording = false;
      if (path != null) {
        // 读取录音文件为字节数据
        // 实际实现需要根据平台读取文件
        return null; // 模拟返回
      }
    }
    return null;
  }

  static Future<Uint8List?> recordForDuration(Duration duration) async {
    await startRecording();
    await Future.delayed(duration);
    return await stopRecording();
  }

  static bool isRecording() {
    return _isRecording;
  }
}
