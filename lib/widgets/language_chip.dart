import 'package:material_ui/material_ui.dart';
import '../models/app_language.dart';

/// Compact pill showing current language and opening a searchable modal picker.
class LanguageChip extends StatelessWidget {
  const LanguageChip({
    super.key,
    required this.selected,
    required this.onSelected,
    this.compact = false,
    this.labelPrefix,
  });

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;
  final bool compact;
  final String? labelPrefix;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.primaryContainer,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () => showLanguagePickerSheet(
          context: context,
          selected: selected,
          onSelected: onSelected,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 10 : 12,
            vertical: compact ? 6 : 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.translate_rounded,
                size: 16,
                color: scheme.onPrimaryContainer,
              ),
              const SizedBox(width: 6),
              Text(
                compact
                    ? selected.shortCode
                    : '${labelPrefix ?? ''}${selected.nativeName}',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 16,
                color: scheme.onPrimaryContainer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showLanguagePickerSheet({
  required BuildContext context,
  required AppLanguage selected,
  required ValueChanged<AppLanguage> onSelected,
  String title = 'Choose Reading Language',
  bool includeAutoOption = false,
  VoidCallback? onAutoSelected,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _LanguagePickerSheetContent(
      selected: selected,
      onSelected: onSelected,
      title: title,
      includeAutoOption: includeAutoOption,
      onAutoSelected: onAutoSelected,
    ),
  );
}

class _LanguagePickerSheetContent extends StatefulWidget {
  const _LanguagePickerSheetContent({
    required this.selected,
    required this.onSelected,
    required this.title,
    required this.includeAutoOption,
    this.onAutoSelected,
  });

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;
  final String title;
  final bool includeAutoOption;
  final VoidCallback? onAutoSelected;

  @override
  State<_LanguagePickerSheetContent> createState() =>
      _LanguagePickerSheetContentState();
}

class _LanguagePickerSheetContentState
    extends State<_LanguagePickerSheetContent> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final query = _searchController.text.trim().toLowerCase();

    bool matches(AppLanguage lang) {
      if (query.isEmpty) return true;
      return lang.englishName.toLowerCase().contains(query) ||
          lang.nativeName.toLowerCase().contains(query) ||
          lang.shortCode.toLowerCase().contains(query) ||
          lang.regionLabel.toLowerCase().contains(query);
    }

    final regional = AppLanguage.regionalLanguages.where(matches).toList();
    final global = AppLanguage.globalLanguages.where(matches).toList();

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.92,
      builder: (ctx, scrollController) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title, style: theme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  '${AppLanguage.values.length} languages supported — notices, classes & alerts adapt instantly.',
                  style: theme.bodyMedium,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText:
                        'Search Tamil, Malayalam, Telugu, Hindi, Arabic…',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: query.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.clear_rounded, size: 18),
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: [
                      if (widget.includeAutoOption &&
                          widget.onAutoSelected != null &&
                          query.isEmpty) ...[
                        ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          leading: CircleAvatar(
                            backgroundColor: scheme.surfaceContainerHighest,
                            child: Icon(
                              Icons.auto_fix_high_rounded,
                              color: scheme.primary,
                              size: 20,
                            ),
                          ),
                          title: const Text(
                            'Auto-detect language',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: const Text(
                            'Detects Tamil, Malayalam, Telugu, Hindi, Arabic & more',
                          ),
                          onTap: () {
                            Navigator.pop(ctx);
                            widget.onAutoSelected!();
                          },
                        ),
                        const SizedBox(height: 8),
                      ],
                      if (regional.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 4, bottom: 6),
                          child: Text(
                            'ENGLISH & REGIONAL LANGUAGES',
                            style: theme.labelMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        ...regional.map(
                          (lang) => _LanguageTile(
                            lang: lang,
                            isSelected: lang == widget.selected,
                            onTap: () {
                              Navigator.pop(ctx);
                              widget.onSelected(lang);
                            },
                          ),
                        ),
                      ],
                      if (global.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 4,
                            top: 10,
                            bottom: 6,
                          ),
                          child: Text(
                            'MORE GLOBAL LANGUAGES',
                            style: theme.labelMedium?.copyWith(
                              color: scheme.secondary,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        ...global.map(
                          (lang) => _LanguageTile(
                            lang: lang,
                            isSelected: lang == widget.selected,
                            onTap: () {
                              Navigator.pop(ctx);
                              widget.onSelected(lang);
                            },
                          ),
                        ),
                      ],
                      if (regional.isEmpty && global.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 28),
                          child: Center(
                            child: Text(
                              'No language matched "$query"',
                              style: theme.bodyMedium,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.lang,
    required this.isSelected,
    required this.onTap,
  });

  final AppLanguage lang;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: isSelected ? scheme.primary : scheme.outlineVariant,
          ),
        ),
        tileColor: isSelected
            ? scheme.primaryContainer.withValues(alpha: 0.65)
            : scheme.surface,
        leading: CircleAvatar(
          radius: 18,
          backgroundColor:
              isSelected ? scheme.primary : scheme.surfaceContainerHighest,
          child: Text(
            lang.shortCode,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: isSelected ? scheme.onPrimary : scheme.onSurfaceVariant,
            ),
          ),
        ),
        title: Text(
          lang.nativeName,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: scheme.onSurface,
          ),
        ),
        subtitle: Text(
          '${lang.englishName} • ${lang.regionLabel}',
          style: theme.bodySmall,
        ),
        trailing: isSelected
            ? Icon(Icons.check_circle_rounded, color: scheme.primary)
            : null,
        onTap: onTap,
      ),
    );
  }
}
