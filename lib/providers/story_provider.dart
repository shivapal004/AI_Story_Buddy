import 'package:flutter/material.dart';

enum StoryState { idle, preparing, speaking, completed, error }

class StoryProvider extends ChangeNotifier {
  StoryState state = StoryState.idle;

  String? errorMessage;

  bool get isSpeaking => state == StoryState.speaking;

  void setPreparing() {
    state = StoryState.preparing;
    notifyListeners();
  }

  void setSpeaking() {
    state = StoryState.speaking;
    notifyListeners();
  }

  void setCompleted() {
    state = StoryState.completed;
    notifyListeners();
  }

  void setError(String msg) {
    errorMessage = msg;
    state = StoryState.error;
    notifyListeners();
  }

  void reset() {
    state = StoryState.idle;
    notifyListeners();
  }
}
