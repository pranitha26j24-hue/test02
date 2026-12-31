import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/app_language.dart';
import '../models/notice.dart';
import '../services/voice_service.dart';
import '../theme/app_theme.dart';
import 'section_header.dart';

class NoticeCard extends StatefulWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.preferredLanguage,
    required this.autoTranslate,
    required this.isBookmarked,
    required this.isRead,
    required this.onTap,
    required this.onToggleBookmark,
  });

  final CommunityNotice notice;
  final AppLanguage preferredLanguage;
  final bool autoTranslate;
  final bool isBookmarked;
  final bool isRead;
  final VoidCallback onTap;
  final VoidCallback onToggleBookmark;

  @override
  State<NoticeCard> createState() => _NoticeCardState();
}

class _NoticeCardState extends State<NoticeCard> {
  bool _showOriginalOverride = false;

  @override
  void didUpdateWidget(covariant NoticeCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.preferredLanguage != widget.preferredLanguage ||
        oldWidget.autoTranslate != widget.autoTranslate) {
      _showOriginalOverride = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final notice = widget.notice;

    final isTranslatedMode = widget.autoTranslate &&
        !_showOriginalOverride &&
        widget.preferredLanguage != notice.originalLanguage;

    final activeLang = isTranslatedMode
        ? widget.preferredLanguage
        : notice.originalLanguage;
    final content = notice.translationFor(activeLang);

    final urgencyAccent = switch (notice.urgency) {
      NoticeUrgency.urgent => scheme.error,
      NoticeUrgency.important => AppColors.warningAmber,
      NoticeUrgency.info => scheme.primary,
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: widget.onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 4.5, color: urgencyAccent),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Meta row: category, urgency, bookmark
                      Row(
                        children: [
                          StatusPill(
                            label: notice.category.shortLabel,
                            foreground: notice.category.color,
                            background: scheme.brightness == Brightness.dark
                                ? notice.category.color.withValues(alpha: 0.2)
                                : notice.category.softColor,
                            icon: notice.category.icon,
                          ),
                          const SizedBox(width: 6),
                          if (notice.attachment != null &&
                              notice.attachment!.type != NoticeAttachmentType.text)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: StatusPill(
                                label: notice.attachment!.type.label,
                                foreground: notice.attachment!.type.color,
                                background: scheme.brightness == Brightness.dark
                                    ? notice.attachment!.type.color
                                        .withValues(alpha: 0.22)
                                    : notice.attachment!.type.softColor,
                                icon: notice.attachment!.type.icon,
                              ),
                            ),
                          if (notice.urgency != NoticeUrgency.info)
                            StatusPill(
                              label: notice.urgency.label,
                              foreground: notice.urgency.color,
                              background: scheme.brightness == Brightness.dark
                                  ? notice.urgency.color.withValues(alpha: 0.22)
                                  : notice.urgency.softColor,
                            ),
                          const Spacer(),
                          IconButton(
                            onPressed: widget.onToggleBookmark,
                            visualDensity: VisualDensity.compact,
                            tooltip: widget.isBookmarked
                                ? 'Remove bookmark'
                                : 'Save notice',
                            icon: Icon(
                              widget.isBookmarked
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_outline_rounded,
                              size: 20,
                              color: widget.isBookmarked
                                  ? scheme.secondary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Direction-aware title & summary
                      Directionality(
                        textDirection: activeLang.textDirection,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              content.title,
                              style: textTheme.titleMedium?.copyWith(
                                height: 1.28,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              content.summary,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Translation status & quick toggle strip
                      if (widget.preferredLanguage != notice.originalLanguage)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isTranslatedMode
                                          ? Icons.translate_rounded
                                          : Icons.article_outlined,
                                      size: 13,
                                      color: scheme.primary,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      isTranslatedMode
                                          ? '${notice.originalLanguage.shortCode} → ${widget.preferredLanguage.nativeName}'
                                          : 'Original (${notice.originalLanguage.nativeName})',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () {
                                  setState(() {
                                    _showOriginalOverride =
                                        !_showOriginalOverride;
                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    isTranslatedMode
                                        ? 'Show original'
                                        : 'Translate',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: scheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      // Footer: issuer, area, date, read-aloud chip
                      Row(
                        children: [
                          if (notice.isVerifiedIssuer) ...[
                            Icon(
                              Icons.verified_rounded,
                              size: 14,
                              color: scheme.tertiary,
                            ),
                            const SizedBox(width: 4),
                          ],
                          Expanded(
                            child: Text(
                              '${notice.neighbourhood} • ${notice.effectiveDate} • ${formatRelativeTime(notice.postedAt)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Builder(
                            builder: (context) {
                              final voice = context.watch<VoiceService>();
                              final speechKey =
                                  'card-${notice.id}-${activeLang.code}';
                              final isPlaying = voice.isSpeakingFor(speechKey);
                              return InkWell(
                                borderRadius: BorderRadius.circular(999),
                                onTap: () {
                                  voice.toggleSpeak(
                                    key: speechKey,
                                    text: '${content.title}. ${content.summary}',
                                    language: activeLang,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isPlaying
                                        ? scheme.secondaryContainer
                                        : scheme.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isPlaying
                                            ? Icons.pause_rounded
                                            : Icons.volume_up_outlined,
                                        size: 14,
                                        color: isPlaying
                                            ? AppColors.leafGreen
                                            : scheme.onSurfaceVariant,
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        isPlaying ? 'Pause' : 'Listen',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: isPlaying
                                              ? AppColors.leafGreen
                                              : scheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          if (widget.isRead) ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: scheme.tertiary,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
