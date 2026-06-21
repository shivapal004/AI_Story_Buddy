import 'dart:ui';

import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  final FlutterTts _tts = FlutterTts();

  Future<void> init() async {
    await _tts.setLanguage("en-US");
    await _tts.setPitch(1.1);
    await _tts.setSpeechRate(0.45);
  }

  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  void setCompletion(VoidCallback callback) {
    _tts.setCompletionHandler(callback);
  }

  void setError(Function callback) {
    _tts.setErrorHandler((message) {
      callback();
    });
  }

  Future<void> stop() async {
    await _tts.stop();
  }
}
