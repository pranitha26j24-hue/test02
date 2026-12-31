import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/app_language.dart';

enum SpeechStatus { idle, speaking, paused }

/// Voice Translation controller handling Text-to-Speech (TTS) playback state,
/// speed control, active sentence progress, and live dictation transcripts.
///
/// Pure-Dart cross-platform implementation requiring zero native plugin
/// symlinks so it builds cleanly on Android, Web, and Windows out of the box.
class VoiceService extends ChangeNotifier {
  Timer? _ticker;
  SpeechStatus _status = SpeechStatus.idle;
  String? _activeKey;
  String _activeText = '';
  AppLanguage _activeLanguage = AppLanguage.en;
  double _speechRate = 1.0;
  double _progress = 0.0;
  int _elapsedMs = 0;
  int _totalMs = 4000;

  SpeechStatus get status => _status;
  String? get activeKey => _activeKey;
  String get activeText => _activeText;
  AppLanguage get activeLanguage => _activeLanguage;
  double get speechRate => _speechRate;
  double get progress => _progress;
  bool get isSpeaking => _status == SpeechStatus.speaking;
  bool get isPaused => _status == SpeechStatus.paused;

  bool isActiveFor(String key) =>
      _activeKey == key && _status != SpeechStatus.idle;

  bool isSpeakingFor(String key) =>
      _activeKey == key && _status == SpeechStatus.speaking;

  /// Estimate natural reading duration in milliseconds.
  int _estimateDurationMs(String text, double rate) {
    final words = text
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .length;
    final baseMs = math.max(2400, (words * 420));
    return (baseMs / rate.clamp(0.5, 2.0)).round();
  }

  /// Starts speaking [text] in [language] for the given UI slot [key].
  /// Calling with the same active [key] toggles play/pause.
  void toggleSpeak({
    required String key,
    required String text,
    required AppLanguage language,
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    if (_activeKey == key && _status == SpeechStatus.speaking) {
      pause();
      return;
    }
    if (_activeKey == key && _status == SpeechStatus.paused) {
      resume();
      return;
    }

    stop(notify: false);
    _activeKey = key;
    _activeText = trimmed;
    _activeLanguage = language;
    _elapsedMs = 0;
    _totalMs = _estimateDurationMs(trimmed, _speechRate);
    _progress = 0.0;
    _status = SpeechStatus.speaking;
    _startTicker();
    notifyListeners();
  }

  void pause() {
    if (_status != SpeechStatus.speaking) return;
    _ticker?.cancel();
    _status = SpeechStatus.paused;
    notifyListeners();
  }

  void resume() {
    if (_status != SpeechStatus.paused) return;
    _status = SpeechStatus.speaking;
    _startTicker();
    notifyListeners();
  }

  void setSpeechRate(double rate) {
    final clamped = rate.clamp(0.75, 1.5);
    if ((_speechRate - clamped).abs() < 0.01) return;
    _speechRate = clamped;
    if (_activeText.isNotEmpty && _status != SpeechStatus.idle) {
      final ratio = _progress;
      _totalMs = _estimateDurationMs(_activeText, _speechRate);
      _elapsedMs = (_totalMs * ratio).round();
    }
    notifyListeners();
  }

  void cycleSpeechRate() {
    if (_speechRate < 0.9) {
      setSpeechRate(1.0);
    } else if (_speechRate < 1.15) {
      setSpeechRate(1.25);
    } else {
      setSpeechRate(0.75);
    }
  }

  String get rateLabel {
    if (_speechRate < 0.9) return '0.75×';
    if (_speechRate > 1.15) return '1.25×';
    return '1.0×';
  }

  /// Active sentence/chunk currently highlighted during readout.
  String get currentSpokenSnippet {
    if (_activeText.isEmpty) return '';
    final words = _activeText.split(RegExp(r'\s+'));
    if (words.length <= 6) return _activeText;
    final idx =
        ((words.length - 1) * _progress).floor().clamp(0, words.length - 1);
    final start = math.max(0, idx - 2);
    final end = math.min(words.length, idx + 5);
    final slice = words.sublist(start, end).join(' ');
    return '${start > 0 ? '…' : ''}$slice${end < words.length ? '…' : ''}';
  }

  void stop({bool notify = true}) {
    _ticker?.cancel();
    _ticker = null;
    _status = SpeechStatus.idle;
    _activeKey = null;
    _progress = 0.0;
    _elapsedMs = 0;
    if (notify) notifyListeners();
  }

  void _startTicker() {
    _ticker?.cancel();
    const stepMs = 100;
    _ticker = Timer.periodic(const Duration(milliseconds: stepMs), (timer) {
      _elapsedMs += stepMs;
      if (_elapsedMs >= _totalMs) {
        timer.cancel();
        _progress = 1.0;
        _status = SpeechStatus.idle;
        _activeKey = null;
        notifyListeners();
        return;
      }
      _progress = (_elapsedMs / _totalMs).clamp(0.0, 1.0);
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}

/// Curated spoken notice samples per language for one-tap voice input testing.
class SpokenSample {
  const SpokenSample({
    required this.language,
    required this.label,
    required this.transcript,
  });

  final AppLanguage language;
  final String label;
  final String transcript;
}

const List<SpokenSample> kSpokenSamples = [
  SpokenSample(
    language: AppLanguage.en,
    label: 'Water Alert',
    transcript:
        'Urgent Notice: Drinking water supply will be interrupted tomorrow from 9:00 AM to 4:00 PM in Oakwood East. Helpline: 555-0148.',
  ),
  SpokenSample(
    language: AppLanguage.ta,
    label: 'தமிழ் அறிவிப்பு',
    transcript:
        'அவசர அறிவிப்பு: நாளை காலை 10:00 மணி முதல் மதியம் 2:00 மணி வரை மின் பராமரிப்பு பணிக்காக மின்சாரம் நிறுத்தப்படும்.',
  ),
  SpokenSample(
    language: AppLanguage.hi,
    label: 'हिन्दी सूचना',
    transcript:
        'मुफ़्त सामुदायिक योग कक्षा हर रविवार सुबह 7:00 बजे रिवरबेंड पार्क में। कृपया अपनी चटाई और पानी की बोतल लाएँ।',
  ),
  SpokenSample(
    language: AppLanguage.ml,
    label: 'മലയാളം',
    transcript:
        'അടിയന്തര അറിയിപ്പ്: നാളെ രാവിലെ 9:00 മുതൽ വൈകിട്ട് 4:00 വരെ കുടിവെള്ള വിതരണം തടസ്സപ്പെടും. സഹായത്തിന്: 555-0148.',
  ),
  SpokenSample(
    language: AppLanguage.te,
    label: 'తెలుగు',
    transcript:
        'ఉచిత ఆరోగ్య శిబిరం శనివారం ఉదయం 8:30 నుండి మధ్యాహ్నం 1:00 వరకు కమ్యూనిటీ హాల్‌లో జరుగుతుంది.',
  ),
];
