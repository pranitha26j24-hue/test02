import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../models/notice.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/language_chip.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import '../widgets/speech_readout_bar.dart';

enum _DetailViewMode { translated, original, compare }

class NoticeDetailScreen extends StatefulWidget {
  const NoticeDetailScreen({super.key, required this.noticeId});

  final String noticeId;

  @override
  State<NoticeDetailScreen> createState() => _NoticeDetailScreenState();
}

class _NoticeDetailScreenState extends State<NoticeDetailScreen> {
  _DetailViewMode _viewMode = _DetailViewMode.translated;
  AppLanguage? _overrideLang;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final notice = state.findNoticeById(widget.noticeId);

    if (notice == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Notice')),
        body: const EmptyStateCard(
          icon: Icons.info_outline_rounded,
          title: 'Notice unavailable',
          message: 'This notice may have been removed.',
        ),
      );
    }

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final targetLang = _overrideLang ?? state.preferredLanguage;
    final translated = notice.translationFor(targetLang);
    final original = notice.originalTranslation;
    final isBookmarked = state.isBookmarked(notice.id);
    final isRead = state.isRead(notice.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notice Details'),
        actions: [
          IconButton(
            tooltip: isBookmarked ? 'Remove bookmark' : 'Save notice',
            onPressed: () => state.toggleBookmark(notice.id),
            icon: Icon(
              isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_outline_rounded,
              color: isBookmarked ? scheme.secondary : null,
            ),
          ),
          IconButton(
            tooltip: 'Copy translated notice',
            onPressed: () {
              Clipboard.setData(
                ClipboardData(
                  text:
                      '${translated.title}\n\n${translated.body}\n\nWhen: ${notice.effectiveDate} (${notice.timeWindow})\nWhere: ${notice.location}\nContact: ${notice.contact}',
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Copied in ${targetLang.nativeName}'),
                ),
              );
            },
            icon: const Icon(Icons.copy_rounded),
          ),
        ],
      ),
      body: ResponsiveCenter(
        maxWidth: 780,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Category, urgency, language picker row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              StatusPill(
                label: notice.category.label,
                foreground: notice.category.color,
                background: scheme.brightness == Brightness.dark
                    ? notice.category.color.withValues(alpha: 0.2)
                    : notice.category.softColor,
                icon: notice.category.icon,
              ),
              StatusPill(
                label: notice.urgency.label,
                foreground: notice.urgency.color,
                background: scheme.brightness == Brightness.dark
                    ? notice.urgency.color.withValues(alpha: 0.2)
                    : notice.urgency.softColor,
              ),
              LanguageChip(
                selected: targetLang,
                onSelected: (lang) => setState(() => _overrideLang = lang),
                labelPrefix: 'Read: ',
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Quick one-tap language conversion bar across all 12 languages
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: AppLanguage.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 6),
              itemBuilder: (context, idx) {
                final lang = AppLanguage.values[idx];
                final isSelected = lang == targetLang;
                return ChoiceChip(
                  label: Text(
                    '${lang.nativeName} (${lang.shortCode})',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? scheme.onPrimary : scheme.onSurface,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: scheme.primary,
                  showCheckmark: false,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  onSelected: (_) {
                    setState(() {
                      _overrideLang = lang;
                      if (_viewMode == _DetailViewMode.original) {
                        _viewMode = _DetailViewMode.translated;
                      }
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Text-to-Speech (TTS) audio readout bar
          SpeechReadoutBar(
            speechKey: 'notice-detail-${notice.id}-${targetLang.code}',
            text: '${translated.title}. ${translated.body} ${translated.actionNeeded}',
            language: targetLang,
            label: 'Listen to translated notice',
          ),
          const SizedBox(height: 12),

          // View mode switcher: Translated / Original / Compare
          SegmentedButton<_DetailViewMode>(
            segments: const [
              ButtonSegment(
                value: _DetailViewMode.translated,
                label: Text('Translated'),
                icon: Icon(Icons.translate_rounded, size: 17),
              ),
              ButtonSegment(
                value: _DetailViewMode.original,
                label: Text('Original'),
                icon: Icon(Icons.article_outlined, size: 17),
              ),
              ButtonSegment(
                value: _DetailViewMode.compare,
                label: Text('Compare'),
                icon: Icon(Icons.compare_arrows_rounded, size: 17),
              ),
            ],
            selected: {_viewMode},
            onSelectionChanged: (selection) {
              setState(() => _viewMode = selection.first);
            },
          ),
          const SizedBox(height: 14),

          if (_viewMode == _DetailViewMode.translated ||
              _viewMode == _DetailViewMode.compare)
            _ContentCard(
              badge: targetLang == notice.originalLanguage
                  ? 'Original • ${targetLang.nativeName}'
                  : '${notice.originalLanguage.shortCode} → ${targetLang.nativeName} • ${translated.qualityLabel}',
              language: targetLang,
              translation: translated,
              highlighted: true,
            ),

          if (_viewMode == _DetailViewMode.compare) const SizedBox(height: 12),

          if (_viewMode == _DetailViewMode.original ||
              _viewMode == _DetailViewMode.compare)
            _ContentCard(
              badge: 'Original • ${notice.originalLanguage.nativeName}',
              language: notice.originalLanguage,
              translation: original,
              highlighted: _viewMode == _DetailViewMode.original,
            ),

          const SizedBox(height: 14),

          // Attached Document / Image Flyer Preview Card (Admin uploads)
          if (notice.attachment != null &&
              notice.attachment!.type != NoticeAttachmentType.text) ...[
            _AttachmentPreviewCard(attachment: notice.attachment!),
            const SizedBox(height: 14),
          ],

          // Key extracted facts card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Key Notice Facts', style: textTheme.titleMedium),
                const SizedBox(height: 12),
                _FactRow(
                  icon: Icons.calendar_today_rounded,
                  label: 'Date',
                  value: notice.effectiveDate,
                ),
                _FactRow(
                  icon: Icons.schedule_rounded,
                  label: 'Time',
                  value: notice.timeWindow,
                ),
                _FactRow(
                  icon: Icons.location_on_outlined,
                  label: 'Location',
                  value: '${notice.location} (${notice.neighbourhood})',
                ),
                _FactRow(
                  icon: Icons.phone_outlined,
                  label: 'Contact',
                  value: notice.contact,
                ),
                _FactRow(
                  icon: notice.isVerifiedIssuer
                      ? Icons.verified_rounded
                      : Icons.person_outline_rounded,
                  label: 'Issued by',
                  value: notice.issuer,
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isRead ? AppColors.successSage : scheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  onPressed: () => state.toggleReadAcknowledgement(notice.id),
                  icon: Icon(
                    isRead
                        ? Icons.check_circle_rounded
                        : Icons.done_all_rounded,
                  ),
                  label: Text(
                    isRead
                        ? 'Read (${notice.acknowledgedCount})'
                        : 'Mark as Read (${notice.acknowledgedCount})',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () => _showSuggestImprovementSheet(
                  context,
                  state,
                  notice,
                  targetLang,
                ),
                icon: const Icon(Icons.edit_note_rounded),
                label: const Text('Improve'),
              ),
            ],
          ),
        ],
        ),
      ),
    );
  }

  Future<void> _showSuggestImprovementSheet(
    BuildContext context,
    AppState state,
    CommunityNotice notice,
    AppLanguage lang,
  ) {
    final current = notice.translationFor(lang);
    final titleCtrl = TextEditingController(text: current.title);
    final bodyCtrl = TextEditingController(text: current.body);

    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Improve ${lang.nativeName} Translation',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Help neighbours understand this notice more accurately.',
                  style: Theme.of(ctx).textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Improved Title'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bodyCtrl,
                  maxLines: 4,
                  decoration:
                      const InputDecoration(labelText: 'Improved Full Notice'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    state.suggestNoticeTranslation(
                      noticeId: notice.id,
                      language: lang,
                      title: titleCtrl.text,
                      body: bodyCtrl.text,
                    );
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Saved improved ${lang.nativeName} translation',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Save Community Translation'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContentCard extends StatelessWidget {
  const _ContentCard({
    required this.badge,
    required this.language,
    required this.translation,
    required this.highlighted,
  });

  final String badge;
  final AppLanguage language;
  final NoticeTranslation translation;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: highlighted ? scheme.primary.withValues(alpha: 0.45) : scheme.outline,
          width: highlighted ? 1.4 : 1,
        ),
      ),
      child: Directionality(
        textDirection: language.textDirection,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: StatusPill(
                label: badge,
                foreground: highlighted ? scheme.primary : scheme.onSurfaceVariant,
                background: highlighted
                    ? scheme.primaryContainer
                    : scheme.surfaceContainerHighest,
                icon: translation.isCommunityImproved
                    ? Icons.volunteer_activism_rounded
                    : Icons.translate_rounded,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              translation.title,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Text(translation.body, style: textTheme.bodyLarge),
            if (translation.actionNeeded.isNotEmpty) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.tips_and_updates_rounded,
                      size: 18,
                      color: scheme.secondary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        translation.actionNeeded,
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AttachmentPreviewCard extends StatelessWidget {
  const _AttachmentPreviewCard({required this.attachment});

  final NoticeAttachment attachment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final type = attachment.type;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: type.color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          TintedIconBox(
            icon: type.icon,
            color: type.color,
            size: 48,
            iconSize: 24,
            radius: 14,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    StatusPill(
                      label: '${type.label} Attachment',
                      foreground: type.color,
                      background: scheme.brightness == Brightness.dark
                          ? type.color.withValues(alpha: 0.22)
                          : type.softColor,
                    ),
                    if (attachment.pageCount != null) ...[
                      const SizedBox(width: 6),
                      Text(
                        '${attachment.pageCount} pages',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  attachment.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (attachment.sizeLabel.isNotEmpty)
                  Text(attachment.sizeLabel, style: textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Copy file reference',
            onPressed: () {
              Clipboard.setData(
                ClipboardData(
                  text: attachment.filePath ?? attachment.fileName,
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Copied ${attachment.fileName} reference'),
                ),
              );
            },
            icon: Icon(Icons.copy_rounded, color: type.color, size: 19),
          ),
        ],
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
