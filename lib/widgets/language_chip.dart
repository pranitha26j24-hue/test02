import 'package:material_ui/material_ui.dart';
import '../models/app_language.dart';

/// Compact pill showing current language and opening a clean modal picker.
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
    builder: (ctx) {
      final scheme = Theme.of(ctx).colorScheme;
      final theme = Theme.of(ctx).textTheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.titleLarge),
              const SizedBox(height: 4),
              Text(
                'Notices, key facts, and classes adapt immediately.',
                style: theme.bodyMedium,
              ),
              const SizedBox(height: 14),
              if (includeAutoOption && onAutoSelected != null) ...[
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
                  subtitle: const Text('Detects script and civic keywords'),
                  onTap: () {
                    Navigator.pop(ctx);
                    onAutoSelected();
                  },
                ),
                const SizedBox(height: 4),
              ],
              ...AppLanguage.values.map((lang) {
                final isSelected = lang == selected;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: isSelected
                            ? scheme.primary
                            : Colors.transparent,
                      ),
                    ),
                    tileColor: isSelected
                        ? scheme.primaryContainer.withValues(alpha: 0.65)
                        : null,
                    leading: CircleAvatar(
                      radius: 18,
                      backgroundColor: isSelected
                          ? scheme.primary
                          : scheme.surfaceContainerHighest,
                      child: Text(
                        lang.shortCode,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: isSelected
                              ? scheme.onPrimary
                              : scheme.onSurfaceVariant,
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
                      lang.isRtl
                          ? '${lang.englishName} • Right-to-left'
                          : lang.englishName,
                      style: theme.bodySmall,
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check_circle_rounded, color: scheme.primary)
                        : null,
                    onTap: () {
                      Navigator.pop(ctx);
                      onSelected(lang);
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      );
    },
  );
}
