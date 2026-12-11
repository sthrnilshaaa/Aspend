import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechService {
  static final SpeechService _instance = SpeechService._internal();
  factory SpeechService() => _instance;
  SpeechService._internal();

  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _lastWords = '';

  bool get isEnabled => _speechEnabled;
  bool get isListening => _speechToText.isListening;
  String get lastWords => _lastWords;

  Future<bool> initSpeech() async {
    try {
      _speechEnabled = await _speechToText.initialize(
        onStatus: (status) => debugPrint('Speech Status: $status'),
        onError: (errorNotification) => debugPrint('Speech Error: $errorNotification'),
      );
      if (!_speechEnabled) {
        debugPrint('Speech recognition initialization failed or was denied.');
      }
      return _speechEnabled;
    } catch (e) {
      debugPrint('Error initializing speech recognition: $e');
      return false;
    }
  }

  /// [localeId] picks which language speech recognition listens for. Left
  /// null, `speech_to_text` falls back to the device's own default locale —
  /// which previously happened unconditionally, regardless of whichever of
  /// the app's 10 languages the user had actually selected in Settings.
  /// Resolve one with [localeIdFor] before calling this.
  Future<void> startListening(Function(String) onResult, {String? localeId}) async {
    _lastWords = '';
    await _speechToText.listen(
      onResult: (SpeechRecognitionResult result) {
        _lastWords = result.recognizedWords;
        onResult(_lastWords);
      },
      listenOptions: SpeechListenOptions(
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 5),
        cancelOnError: true,
        listenMode: ListenMode.confirmation,
        localeId: localeId,
      ),
    );
  }

  /// Best-effort match of the app's own language setting (e.g. 'hi') to a
  /// speech-recognition locale actually installed on this device (e.g.
  /// 'hi_IN'). Returns null — "use the device default" — when the app is
  /// following system language or nothing on-device matches, so this can
  /// never turn into a hard failure of voice input.
  Future<String?> localeIdFor(String? appLanguageCode) async {
    if (appLanguageCode == null) return null;
    try {
      final available = await _speechToText.locales();
      for (final l in available) {
        if (l.localeId.toLowerCase().startsWith(appLanguageCode.toLowerCase())) {
          return l.localeId;
        }
      }
    } catch (_) {
      // Falls through to the device default below.
    }
    return null;
  }

  Future<void> stopListening() async {
    await _speechToText.stop();
  }

  void cancelListening() {
    _speechToText.cancel();
  }
}
