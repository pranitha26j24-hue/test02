import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../data/phrasebook_data.dart';
import '../models/app_language.dart';
import '../models/translation_record.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/language_chip.dart';
import '../widgets/post_notice_sheet.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import '../widgets/speech_readout_bar.dart';
import '../widgets/voice_input_sheet.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  final _inputController = TextEditingController();
  AppLanguage? _explicitSource;
  AppLanguage? _targetOverride;
  TranslationRecord? _latestResult;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isWide = ResponsiveLayout.isTablet(context);
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);
    final targetLang = _targetOverride ??
        (state.preferredLanguage == AppLanguage.en
            ? AppLanguage.ta
            : state.preferredLanguage);
    final detectedSource =
        _explicitSource ?? state.translator.detectLanguage(_inputController.text);

    final inputCard = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outline),
        boxShadow: AppColors.softShadow(scheme.brightness),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              TintedIconBox(
                icon: Icons.edit_note_rounded,
                color: scheme.primary,
                size: 32,
                iconSize: 18,
                radius: 10,
              ),
              const SizedBox(width: 8),
              Text(
                'Notice Text',
                style: textTheme.labelLarge,
              ),
              const Spacer(),
              Text(
                '${_inputController.text.length} chars',
                style: textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _inputController,
            maxLines: isWide ? 6 : 4,
            minLines: isWide ? 5 : 3,
            textDirection: detectedSource.textDirection,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText:
                  'Paste a community notice, WhatsApp alert, flyer text, or SMS here...',
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const Divider(),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      final result = await showVoiceInputSheet(
                        context: context,
                        initialLanguage: _explicitSource ?? detectedSource,
                      );
                      if (result != null && mounted) {
                        setState(() {
                          _inputController.text = result.transcript;
                          _explicitSource = result.language;
                        });
                        _runTranslation(
                          state,
                          result.language == targetLang
                              ? (result.language == AppLanguage.en
                                  ? AppLanguage.ta
                                  : AppLanguage.en)
                              : targetLang,
                        );
                      }
                    },
                    icon: const Icon(Icons.mic_rounded, size: 18),
                    label: const Text('Speak'),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      final data = await Clipboard.getData('text/plain');
                      final text = data?.text?.trim() ?? '';
                      if (text.isEmpty && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Clipboard is empty'),
                          ),
                        );
                        return;
                      }
                      setState(() {
                        _inputController.text = text;
                        _explicitSource = null;
                      });
                    },
                    icon: const Icon(Icons.paste_rounded, size: 17),
                    label: const Text('Paste'),
                  ),
                  if (_inputController.text.isNotEmpty)
                    TextButton(
                      onPressed: () => setState(() {
                        _inputController.clear();
                        _latestResult = null;
                      }),
                      child: const Text('Clear'),
                    ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _inputController.text.trim().isEmpty
                    ? null
                    : () => _runTranslation(state, targetLang),
                icon: const Icon(Icons.translate_rounded, size: 18),
                label: const Text('Translate'),
              ),
            ],
          ),
        ],
      ),
    );

    final outputCard = _latestResult != null
        ? Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.primaryContainer.withValues(alpha: 0.52),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: scheme.primary.withValues(alpha: 0.35),
              ),
              boxShadow: AppColors.softShadow(scheme.brightness),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    StatusPill(
                      label: _latestResult!.qualityLabel,
                      icon: _latestResult!.qualityLabel ==
                              'Verified Community Match'
                          ? Icons.verified_rounded
                          : Icons.offline_bolt_rounded,
                      foreground: scheme.primary,
                      background: scheme.surface,
                    ),
                    const Spacer(),
                    Text(
                      '${_latestResult!.sourceLanguage.shortCode} → ${_latestResult!.targetLanguage.shortCode}',
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Directionality(
                  textDirection: _latestResult!.targetLanguage.textDirection,
                  child: SelectableText(
                    _latestResult!.translatedText,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.52,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SpeechReadoutBar(
                  speechKey: 'translate-${_latestResult!.id}',
                  text: _latestResult!.translatedText,
                  language: _latestResult!.targetLanguage,
                  label: 'Read translation aloud',
                ),
                if (_latestResult!.extractedFacts.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _latestResult!.extractedFacts
                        .map(
                          (fact) => StatusPill(
                            label: fact,
                            foreground: AppColors.successSage,
                            background: scheme.surface,
                            icon: Icons.check_circle_outline_rounded,
                          ),
                        )
                        .toList(),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: scheme.surface,
                        ),
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(
                              text: _latestResult!.translatedText,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Translated notice copied'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy_rounded, size: 17),
                        label: const Text('Copy'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          final posted = await showPostNoticeSheet(
                            context: context,
                            state: state,
                            initialBody: _latestResult!.sourceText,
                            initialLanguage: _latestResult!.sourceLanguage,
                          );
                          if (posted != null && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Shared to community Notices board',
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.campaign_outlined, size: 18),
                        label: const Text('Share Notice'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        : (isWide
            ? Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: scheme.outline,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TintedIconBox(
                      icon: Icons.translate_rounded,
                      color: scheme.secondary,
                      size: 54,
                      iconSize: 28,
                      radius: 16,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Translation appears here',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Paste a notice or tap any sample chip above for instant offline translation with extracted times and phone numbers.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink());

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad.left,
        title: const Text('Instant Translator'),
        actions: [
          if (state.translationHistory.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(right: hPad.right - 8),
              child: IconButton(
                tooltip: 'Clear history',
                onPressed: () {
                  state.clearTranslationHistory();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Translation history cleared')),
                  );
                },
                icon: const Icon(Icons.delete_sweep_outlined),
              ),
            ),
        ],
      ),
      body: ResponsiveCenter(
        child: ListView(
          padding: EdgeInsets.fromLTRB(hPad.left, 6, hPad.right, 36),
          children: [
            // Language direction bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: scheme.outline),
                boxShadow: AppColors.softShadow(scheme.brightness),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => showLanguagePickerSheet(
                        context: context,
                        selected: detectedSource,
                        title: 'Source Language',
                        includeAutoOption: true,
                        onAutoSelected: () =>
                            setState(() => _explicitSource = null),
                        onSelected: (lang) =>
                            setState(() => _explicitSource = lang),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        child: Column(
                          children: [
                            Text(
                              _explicitSource == null ? 'AUTO-DETECT' : 'FROM',
                              style:
                                  textTheme.labelMedium?.copyWith(fontSize: 10),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _explicitSource == null &&
                                      _inputController.text.trim().isEmpty
                                  ? 'Any Script'
                                  : detectedSource.nativeName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmall?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Swap languages',
                    onPressed: () {
                      setState(() {
                        final oldSource = detectedSource;
                        _explicitSource = targetLang;
                        _targetOverride = oldSource;
                        if (_latestResult != null &&
                            _latestResult!.translatedText.isNotEmpty) {
                          _inputController.text = _latestResult!.translatedText;
                        }
                      });
                    },
                    icon: const Icon(Icons.swap_horiz_rounded),
                  ),
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => showLanguagePickerSheet(
                        context: context,
                        selected: targetLang,
                        title: 'Translate To',
                        onSelected: (lang) =>
                            setState(() => _targetOverride = lang),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        child: Column(
                          children: [
                            Text(
                              'TO',
                              style:
                                  textTheme.labelMedium?.copyWith(fontSize: 10),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              targetLang.nativeName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmall?.copyWith(
                                color: scheme.secondary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Existing community notice converter strip
            Row(
              children: [
                Text(
                  'Convert a community notice',
                  style: textTheme.labelLarge,
                ),
                const Spacer(),
                Text(
                  '12 languages',
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: state.notices.length,
                separatorBuilder: (_, _) => const SizedBox(width: 7),
                itemBuilder: (context, idx) {
                  final notice = state.notices[idx];
                  final orig = notice.originalTranslation;
                  return ActionChip(
                    avatar: Icon(
                      notice.category.icon,
                      size: 16,
                      color: notice.category.color,
                    ),
                    label: Text(
                      orig.title.length > 26
                          ? '${orig.title.substring(0, 24)}…'
                          : orig.title,
                    ),
                    onPressed: () {
                      setState(() {
                        _inputController.text = orig.body;
                        _explicitSource = notice.originalLanguage;
                        if (targetLang == notice.originalLanguage) {
                          _targetOverride =
                              notice.originalLanguage == AppLanguage.en
                                  ? AppLanguage.ta
                                  : AppLanguage.en;
                        }
                      });
                      _runTranslation(state, _targetOverride ?? targetLang);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // Sample chips
            Text('Try a sample notice', style: textTheme.labelLarge),
            const SizedBox(height: 7),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: kSampleNoticePrompts.length,
                separatorBuilder: (_, _) => const SizedBox(width: 7),
                itemBuilder: (context, idx) {
                  final sample = kSampleNoticePrompts[idx];
                  return ActionChip(
                    avatar: Icon(
                      Icons.bolt_rounded,
                      size: 16,
                      color: scheme.primary,
                    ),
                    label: Text(sample.label),
                    onPressed: () {
                      setState(() {
                        _inputController.text = sample.text;
                        _explicitSource = null;
                        if (targetLang == sample.language) {
                          _targetOverride = sample.language == AppLanguage.en
                              ? AppLanguage.ta
                              : AppLanguage.en;
                        }
                      });
                      _runTranslation(state, _targetOverride ?? targetLang);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 14),

            // Responsive input/output layout
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: inputCard),
                  const SizedBox(width: 14),
                  Expanded(child: outputCard),
                ],
              )
            else ...[
              inputCard,
              if (_latestResult != null) ...[
                const SizedBox(height: 14),
                outputCard,
              ],
            ],

            // Translation history
            if (state.translationHistory.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text('Recent Translations', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              ...state.translationHistory.take(5).map(
                    (rec) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          onTap: () => setState(() {
                            _inputController.text = rec.sourceText;
                            _targetOverride = rec.targetLanguage;
                            _latestResult = rec;
                          }),
                          leading: CircleAvatar(
                            backgroundColor: scheme.primaryContainer,
                            child: Text(
                              rec.targetLanguage.shortCode,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                color: scheme.primary,
                              ),
                            ),
                          ),
                          title: Text(
                            rec.translatedText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleSmall,
                          ),
                          subtitle: Text(
                            '${rec.sourceLanguage.nativeName} → ${rec.targetLanguage.nativeName} • ${formatRelativeTime(rec.createdAt)}',
                            style: textTheme.bodySmall,
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () =>
                                state.deleteTranslationRecord(rec.id),
                          ),
                        ),
                      ),
                    ),
                  ),
            ],

            // Community Phrasebook
            const SizedBox(height: 24),
            Text(
              'Quick Phrasebook (${targetLang.nativeName})',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (isWide)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 124,
                ),
                itemCount: kCommunityPhrasebook.length,
                itemBuilder: (context, idx) => _PhraseCard(
                  phrase: kCommunityPhrasebook[idx],
                  targetLang: targetLang,
                ),
              )
            else
              ...kCommunityPhrasebook.map(
                (phrase) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _PhraseCard(
                    phrase: phrase,
                    targetLang: targetLang,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _runTranslation(AppState state, AppLanguage targetLang) {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    FocusScope.of(context).unfocus();
    final record = state.runAndSaveTranslation(
      sourceText: text,
      targetLanguage: targetLang,
      explicitSource: _explicitSource,
    );
    setState(() => _latestResult = record);
  }
}

class _PhraseCard extends StatelessWidget {
  const _PhraseCard({
    required this.phrase,
    required this.targetLang,
  });

  final PhraseItem phrase;
  final AppLanguage targetLang;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                StatusPill(
                  label: phrase.category,
                  foreground: scheme.primary,
                  background: scheme.primaryContainer,
                ),
                const Spacer(),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.copy_rounded, size: 17),
                  tooltip: 'Copy phrase',
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: phrase.textFor(targetLang)),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Phrase copied')),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 6),
            Directionality(
              textDirection: targetLang.textDirection,
              child: Text(
                phrase.textFor(targetLang),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(height: 1.35),
              ),
            ),
            if (targetLang != AppLanguage.en) ...[
              const SizedBox(height: 3),
              Text(
                phrase.english,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
