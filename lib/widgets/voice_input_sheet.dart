import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/app_language.dart';
import '../services/voice_service.dart';
import '../theme/app_theme.dart';
import 'language_chip.dart';

class VoiceInputResult {
  const VoiceInputResult({
    required this.transcript,
    required this.language,
  });

  final String transcript;
  final AppLanguage language;
}

/// Interactive Voice Input sheet with animated microphone waveform,
/// selectable spoken language (all 12), live transcript editor, and quick
/// regional speech samples so residents can dictate notices effortlessly.
Future<VoiceInputResult?> showVoiceInputSheet({
  required BuildContext context,
  required AppLanguage initialLanguage,
}) {
  return showModalBottomSheet<VoiceInputResult>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _VoiceInputSheetContent(initialLanguage: initialLanguage),
  );
}

class _VoiceInputSheetContent extends StatefulWidget {
  const _VoiceInputSheetContent({required this.initialLanguage});

  final AppLanguage initialLanguage;

  @override
  State<_VoiceInputSheetContent> createState() =>
      _VoiceInputSheetContentState();
}

class _VoiceInputSheetContentState extends State<_VoiceInputSheetContent>
    with SingleTickerProviderStateMixin {
  late AppLanguage _spokenLang;
  final _transcriptController = TextEditingController();
  late final AnimationController _pulseController;

  bool _isListening = false;
  Timer? _dictationTimer;
  int _wordCursor = 0;
  List<String> _pendingWords = const [];

  @override
  void initState() {
    super.initState();
    _spokenLang = widget.initialLanguage;
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void dispose() {
    _dictationTimer?.cancel();
    _pulseController.dispose();
    _transcriptController.dispose();
    super.dispose();
  }

  SpokenSample _sampleFor(AppLanguage lang) {
    for (final sample in kSpokenSamples) {
      if (sample.language == lang) return sample;
    }
    return kSpokenSamples.first;
  }

  void _toggleListening() {
    if (_isListening) {
      _stopListening();
    } else {
      _startDictation(_sampleFor(_spokenLang));
    }
  }

  void _startDictation(SpokenSample sample) {
    _dictationTimer?.cancel();
    setState(() {
      _spokenLang = sample.language;
      _isListening = true;
      _transcriptController.clear();
      _pendingWords = sample.transcript.split(RegExp(r'\s+'));
      _wordCursor = 0;
    });
    _pulseController.repeat(reverse: true);

    _dictationTimer = Timer.periodic(
      const Duration(milliseconds: 140),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }
        if (_wordCursor >= _pendingWords.length) {
          _stopListening();
          return;
        }
        setState(() {
          _wordCursor++;
          _transcriptController.text =
              _pendingWords.take(_wordCursor).join(' ');
        });
      },
    );
  }

  void _stopListening() {
    _dictationTimer?.cancel();
    _pulseController.stop();
    if (mounted) {
      setState(() => _isListening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Voice Input', style: textTheme.titleLarge),
                        Text(
                          'Speak a notice or tap a regional voice sample',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  LanguageChip(
                    selected: _spokenLang,
                    onSelected: (lang) => setState(() => _spokenLang = lang),
                    compact: true,
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Animated microphone button & waveform
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _toggleListening,
                      child: AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, child) {
                          final pulse = _isListening ? _pulseController.value : 0.0;
                          return Container(
                            width: 96,
                            height: 96,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: (_isListening
                                      ? AppColors.leafGreen
                                      : AppColors.royalBlue)
                                  .withValues(alpha: 0.12 + (pulse * 0.16)),
                            ),
                            child: Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: _isListening
                                    ? const LinearGradient(
                                        colors: [
                                          AppColors.leafGreen,
                                          AppColors.skyBlue,
                                        ],
                                      )
                                    : AppColors.brandGradient,
                                boxShadow: [
                                  BoxShadow(
                                    color: (_isListening
                                            ? AppColors.leafGreen
                                            : AppColors.royalBlue)
                                        .withValues(alpha: 0.28),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Icon(
                                _isListening
                                    ? Icons.stop_rounded
                                    : Icons.mic_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_isListening)
                      AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, _) => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(7, (i) {
                            final h = 8 +
                                18 *
                                    ((math.sin(
                                              (_pulseController.value *
                                                      math.pi *
                                                      2) +
                                                  (i * 0.7),
                                            ) +
                                            1) /
                                        2);
                            return Container(
                              width: 4,
                              height: h,
                              margin: const EdgeInsets.symmetric(horizontal: 2.5),
                              decoration: BoxDecoration(
                                color: AppColors.leafGreen,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            );
                          }),
                        ),
                      )
                    else
                      Text(
                        'Tap mic to start speaking in ${_spokenLang.nativeName}',
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Quick regional spoken presets
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: kSpokenSamples.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (context, idx) {
                    final sample = kSpokenSamples[idx];
                    return ActionChip(
                      avatar: Icon(
                        Icons.graphic_eq_rounded,
                        size: 16,
                        color: scheme.secondary,
                      ),
                      label: Text(sample.label),
                      onPressed: () => _startDictation(sample),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Editable live transcript
              TextField(
                controller: _transcriptController,
                maxLines: 3,
                minLines: 2,
                textDirection: _spokenLang.textDirection,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Captured Transcript',
                  hintText: 'Your spoken words will appear here…',
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: _transcriptController.text.trim().isEmpty
                          ? null
                          : () {
                              _stopListening();
                              Navigator.of(context).pop(
                                VoiceInputResult(
                                  transcript: _transcriptController.text.trim(),
                                  language: _spokenLang,
                                ),
                              );
                            },
                      icon: const Icon(Icons.check_rounded, size: 19),
                      label: const Text('Translate Speech'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
