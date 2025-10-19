import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// A service class for text-to-speech (TTS) functionality.
///
/// This class wraps the `flutter_tts` package to provide a simple interface
/// for speaking, pausing, and stopping speech. It also allows optional
/// callbacks for success, error, and completion events.
class TTSService {
  /// Creates a new instance of [TTSService] and initializes TTS settings.
  TTSService() {
    _initTts();
  }

  /// Internal instance of [FlutterTts] used for speech synthesis.
  final FlutterTts _flutterTts = FlutterTts();

  /// Initializes the TTS engine with default settings.
  ///
  /// Sets language to 'en-US', speech rate to 0.5, volume to 1.0,
  /// and pitch to 1.0. Can be extended to support other languages or settings.
  Future<void> _initTts() async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.5); // 0.0 to 1.0
    await _flutterTts.setVolume(1); // 0.0 to 1.0
    await _flutterTts.setPitch(1); // 0.5 to 2.0
  }

  /// Speaks the given [text] using the TTS engine.
  ///
  /// Optional callbacks:
  /// - [onSuccess]: Called if the text was successfully passed to the TTS engine.
  /// - [onError]: Called if there was an error speaking the text.
  /// - [onCompleted]: Called when speech has finished.
  ///
  /// Example:
  /// ```dart
  /// ttsService.speak(
  ///   "Hello world",
  ///   onSuccess: () => print("Started speaking"),
  ///   onCompleted: () => print("Finished speaking"),
  /// );
  /// ```
  Future<void> speak(
    String text, {
    VoidCallback? onSuccess,
    VoidCallback? onError,
    VoidCallback? onCompleted,
  }) async {
    if (text.isNotEmpty) {
      final result = await _flutterTts.speak(text);
      if (result == 1) {
        onSuccess?.call();
      } else {
        onError?.call();
      }

      _flutterTts.setCompletionHandler(() {
        onCompleted?.call();
      });
    }
  }

  /// Stops the currently speaking text, if any.
  Future<void> stop() async {
    await _flutterTts.stop();
  }

  /// Pauses the currently speaking text, if supported by the platform.
  Future<void> pause() async {
    await _flutterTts.pause();
  }
}
