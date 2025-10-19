import 'package:flutter/material.dart';
import 'package:sona_mobile/core/utils/permission_utils.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// A utility class that simplifies speech-to-text operations
/// using the [speech_to_text](https://pub.dev/packages/speech_to_text) package.
///
/// Provides methods to initialize speech recognition, start/stop listening,
/// and check availability and listening states.
///
/// Example usage:
/// ```dart
/// await SpeechRecognitionUtils.init(
///   onGranted: () => print("Speech recognition ready"),
///   onDenied: () => print("Permission denied or unavailable"),
///   onError: (error) => print("Error: $error"),
///   onStatus: (status) => print("Status: $status"),
/// );
///
/// if (SpeechRecognitionUtils.isAvailable) {
///   SpeechRecognitionUtils.startListening(
///     onResult: (result) => print("Recognized: ${result.recognizedWords}"),
///   );
/// }
/// ```
class SpeechRecognitionUtils {
  /// Private constructor to prevent instantiation.
  const SpeechRecognitionUtils._();

  /// Singleton instance of the speech recognition engine.
  static final SpeechToText speechToText = SpeechToText();

  /// Default listening options:
  /// - [ListenMode.dictation] for continuous input
  /// - Keeps listening on error
  /// - Emits partial results
  static SpeechListenOptions get options => SpeechListenOptions(
        listenMode: ListenMode.dictation,
        cancelOnError: false,
        partialResults: true,
      );

  /// Maximum silence duration before auto-pausing recognition.
  static Duration get pauseFor => const Duration(minutes: 10);

  /// Maximum total listening duration.
  static Duration get listenFor => const Duration(minutes: 10);

  /// Returns `true` if the engine is actively listening.
  static bool get isListening => speechToText.isListening;

  /// Returns `true` if speech recognition is available on the device.
  static bool get isAvailable => speechToText.isAvailable;

  /// Initializes speech recognition by checking microphone permissions
  /// and setting up the speech engine.
  ///
  /// Callbacks:
  /// - [onGranted] → called when permissions are granted and
  ///   speech recognition is available.
  /// - [onDenied] → called when permissions are denied or
  ///   the device does not support speech recognition.
  /// - [onError] → called when the speech engine emits an error.
  /// - [onStatus] → called when the speech engine status changes
  ///   (e.g., "listening", "notListening").
  static Future<void> init({
    VoidCallback? onGranted,
    VoidCallback? onDenied,
    SpeechErrorListener? onError,
    SpeechStatusListener? onStatus,
  }) async {
    bool available = false;

    // Request microphone permission first
    if (await PermissionUtils.checkAndRequestMicrophonePermission()) {
      available = await speechToText.initialize(
        onStatus: onStatus,
        onError: onError,
      );
    }

    if (available) {
      onGranted?.call();
    } else {
      onDenied?.call();
    }
  }

  /// Starts listening for speech input.
  ///
  /// - [onResult] → called with partial and final recognition results.
  /// - [onSoundLevelChange] → provides updates about input volume levels.
  static Future<void> startListening({
    SpeechResultListener? onResult,
    SpeechSoundLevelChange? onSoundLevelChange,
  }) async {
    try {
      await speechToText.listen(
        onResult: onResult,
        onSoundLevelChange: onSoundLevelChange,
        listenOptions: options,
        pauseFor: pauseFor,
        listenFor: listenFor,
      );
      debugPrint('Start listening');
    } catch (e) {
      debugPrint('Start listening with error: $e');
    }
  }

  /// Stops listening for speech input.
  static Future<void> stopListening() async {
    try {
      await speechToText.stop();
      debugPrint('Stop listening');
    } catch (e) {
      debugPrint('Stop listening with error: $e');
    }
  }
}
