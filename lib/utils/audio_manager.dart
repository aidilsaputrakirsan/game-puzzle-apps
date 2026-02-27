import 'package:flutter/foundation.dart';
import 'package:flame_audio/flame_audio.dart';

class AudioManager {
  static bool _initialized = false;
  static bool _soundEnabled = true;
  static bool _musicEnabled = true;

  static bool get soundEnabled => _soundEnabled;
  static bool get musicEnabled => _musicEnabled;

  static Future<void> init() async {
    if (_initialized) return;
    try {
      await FlameAudio.audioCache.loadAll([
        'tap.wav',
        'correct.wav',
        'wrong.wav',
        'win.wav',
      ]);
      _initialized = true;
    } catch (e) {
      // Audio files might not be available (e.g., on web)
      debugPrint('Audio init failed: $e');
    }
  }

  static void playTap() {
    if (_soundEnabled && _initialized) {
      try {
        FlameAudio.play('tap.wav');
      } catch (_) {}
    }
  }

  static void playCorrect() {
    if (_soundEnabled && _initialized) {
      try {
        FlameAudio.play('correct.wav');
      } catch (_) {}
    }
  }

  static void playWrong() {
    if (_soundEnabled && _initialized) {
      try {
        FlameAudio.play('wrong.wav');
      } catch (_) {}
    }
  }

  static void playWin() {
    if (_soundEnabled && _initialized) {
      try {
        FlameAudio.play('win.wav');
      } catch (_) {}
    }
  }

  static void startBgm() {
    if (_musicEnabled && _initialized) {
      try {
        FlameAudio.bgm.play('bgm.wav', volume: 0.3);
      } catch (_) {}
    }
  }

  static void stopBgm() {
    try {
      FlameAudio.bgm.stop();
    } catch (_) {}
  }

  static void toggleSound() {
    _soundEnabled = !_soundEnabled;
  }

  static void toggleMusic() {
    _musicEnabled = !_musicEnabled;
    if (_musicEnabled) {
      startBgm();
    } else {
      stopBgm();
    }
  }

  static void dispose() {
    stopBgm();
  }
}
