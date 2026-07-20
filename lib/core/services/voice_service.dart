import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';

class VoiceService extends ChangeNotifier {
  final SpeechToText _speech = SpeechToText();
  bool _isListening = false;
  bool _isProcessing = false;
  String _lastWords = '';
  String _status = 'Idle';

  bool get isListening => _isListening;
  bool get isProcessing => _isProcessing;
  String get lastWords => _lastWords;
  String get status => _status;

  void setProcessing(bool value) {
    _isProcessing = value;
    notifyListeners();
  }

  Future<bool> initialize() async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      _status = 'Microphone permission denied';
      notifyListeners();
      return false;
    }

    bool available = await _speech.initialize(
      onStatus: (status) {
        _status = status;
        if (status == 'notListening' || status == 'done') {
          _isListening = false;
        }
        notifyListeners();
      },
      onError: (errorNotification) {
        _status = 'Error: ${errorNotification.errorMsg}';
        _isListening = false;
        notifyListeners();
      },
    );
    return available;
  }

  Future<void> startListening({required Function(String) onResult}) async {
    if (!_isListening) {
      bool available = await initialize();
      if (available) {
        _isListening = true;
        _lastWords = '';
        notifyListeners();

        await _speech.listen(
          onResult: (result) {
            _lastWords = result.recognizedWords;
            if (result.finalResult) {
              _isListening = false;
              onResult(_lastWords);
            }
            notifyListeners();
          },
          listenFor: const Duration(seconds: 60),
          pauseFor: const Duration(seconds: 5),
          localeId: 'en_US',
        );
      }
    }
  }

  Future<void> stopListening() async {
    if (_isListening) {
      await _speech.stop();
      _isListening = false;
      notifyListeners();
    }
  }
}
