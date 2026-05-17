import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';

enum ListenState { idle, recording, analyzing, done, error }

class LiveInsight {
  final String text;
  final String type;
  final DateTime timestamp;

  const LiveInsight({required this.text, required this.type, required this.timestamp});
}

class ListenProvider extends ChangeNotifier {
  final AudioRecorder _recorder = AudioRecorder();

  ListenState _state = ListenState.idle;
  bool _bubbleVisible = false;
  bool _bubbleExpanded = false;
  String _transcript = '';
  final List<LiveInsight> _insights = [];
  String? _error;

  ListenState get state => _state;
  bool get bubbleVisible => _bubbleVisible;
  bool get bubbleExpanded => _bubbleExpanded;
  String get transcript => _transcript;
  List<LiveInsight> get insights => List.unmodifiable(_insights);
  String? get error => _error;
  bool get isRecording => _state == ListenState.recording;

  Future<bool> requestPermissions() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<void> startListening() async {
    final hasPermission = await requestPermissions();
    if (!hasPermission) {
      _error = 'Microphone permission required';
      _state = ListenState.error;
      notifyListeners();
      return;
    }

    try {
      if (await _recorder.hasPermission()) {
        await _recorder.start(
          const RecordConfig(encoder: AudioEncoder.aacLc, bitRate: 128000),
          path: '',
        );
        _state = ListenState.recording;
        _bubbleVisible = true;
        _bubbleExpanded = false;
        _transcript = '';
        _insights.clear();
        _error = null;
        notifyListeners();
      }
    } catch (e) {
      _error = 'Failed to start recording';
      _state = ListenState.error;
      notifyListeners();
    }
  }

  Future<void> stopListening() async {
    try {
      await _recorder.stop();
      _state = ListenState.idle;
      notifyListeners();
    } catch (_) {
      _state = ListenState.idle;
      notifyListeners();
    }
  }

  void toggleBubble() {
    _bubbleVisible = !_bubbleVisible;
    notifyListeners();
  }

  void toggleBubbleExpand() {
    _bubbleExpanded = !_bubbleExpanded;
    notifyListeners();
  }

  void addInsight(String text, String type) {
    _insights.insert(0, LiveInsight(text: text, type: type, timestamp: DateTime.now()));
    notifyListeners();
  }

  void appendTranscript(String text) {
    _transcript = '$_transcript $text'.trim();
    notifyListeners();
  }

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }
}
