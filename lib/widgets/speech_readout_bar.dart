import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../services/voice_service.dart';
import '../theme/app_theme.dart';

/// Inline Text-to-Speech (TTS) audio player bar showing Play/Pause, Stop,
/// speech speed toggle (0.75× / 1.0× / 1.25×), live readout progress,
/// and the currently highlighted snippet.
class SpeechReadoutBar extends StatelessWidget {
  const SpeechReadoutBar({
    super.key,
    required this.speechKey,
    required this.text,
    required this.language,
    this.label = 'Listen to notice',
  });

  final String speechKey;
  final String text;
  final AppLanguage language;
  final String label;

  @override
  Widget build(BuildContext context) {
    final voice = context.watch<VoiceService>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isActive = voice.isActiveFor(speechKey);
    final isSpeaking = voice.isSpeakingFor(speechKey);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isActive
            ? scheme.secondaryContainer.withValues(alpha: 0.72)
            : scheme.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isActive
              ? AppColors.leafGreen.withValues(alpha: 0.45)
              : scheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Material(
                color: isActive ? AppColors.leafGreen : scheme.primary,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => voice.toggleSpeak(
                    key: speechKey,
                    text: text,
                    language: language,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      isSpeaking
                          ? Icons.pause_rounded
                          : Icons.volume_up_rounded,
                      size: 19,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isActive
                          ? (isSpeaking
                              ? 'Speaking in ${language.nativeName}'
                              : 'Paused • ${language.nativeName}')
                          : '$label (${language.nativeName})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isActive
                          ? voice.currentSpokenSnippet
                          : 'Tap play for voice readout with adjustable speed',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection:
                          isActive ? language.textDirection : TextDirection.ltr,
                      style: textTheme.bodySmall?.copyWith(fontSize: 11.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              ActionChip(
                label: Text(
                  voice.rateLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                onPressed: voice.cycleSpeechRate,
              ),
              if (isActive) ...[
                const SizedBox(width: 2),
                IconButton(
                  tooltip: 'Stop readout',
                  visualDensity: VisualDensity.compact,
                  onPressed: voice.stop,
                  icon: Icon(
                    Icons.stop_circle_outlined,
                    size: 20,
                    color: scheme.error,
                  ),
                ),
              ],
            ],
          ),
          if (isActive) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: voice.progress,
                minHeight: 4,
                backgroundColor: scheme.surface,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.leafGreen),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
