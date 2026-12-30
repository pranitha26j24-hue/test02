import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/app_language.dart';
import '../models/community_class.dart';
import '../theme/app_theme.dart';
import 'section_header.dart';

/// Digital check-in pass shown after registering for a neighbourhood class.
Future<void> showRegistrationPassSheet({
  required BuildContext context,
  required CommunityClass communityClass,
  required ClassRegistration registration,
  required AppLanguage preferredLanguage,
  required VoidCallback onCancel,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) {
      final scheme = Theme.of(ctx).colorScheme;
      final textTheme = Theme.of(ctx).textTheme;
      final content = communityClass.translationFor(preferredLanguage);
      final isConfirmed = registration.status == RegistrationStatus.confirmed;

      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      isConfirmed ? 'Class Pass Ready' : 'Waitlist Ticket',
                      style: textTheme.titleLarge,
                    ),
                  ),
                  StatusPill(
                    label: registration.status.label,
                    foreground: isConfirmed
                        ? AppColors.successSage
                        : AppColors.warningAmber,
                    background: isConfirmed
                        ? AppColors.successSageSoft
                        : AppColors.warningAmberSoft,
                    icon: isConfirmed
                        ? Icons.check_circle_rounded
                        : Icons.hourglass_top_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Pass card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: scheme.outline),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.title,
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${communityClass.scheduleDay} • ${communityClass.scheduleTime} (${communityClass.duration})',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${communityClass.venue}, ${communityClass.neighbourhood}',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.lightBorder),
                        ),
                        child: Column(
                          children: [
                            _DeterministicQrGraphic(code: registration.passCode),
                            const SizedBox(height: 8),
                            SelectableText(
                              registration.passCode,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.4,
                                color: AppColors.lightInk,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _PassDetailRow(label: 'Attendee', value: registration.attendeeName),
                    _PassDetailRow(
                      label: 'Seats',
                      value: '${registration.seats} ${registration.seats == 1 ? 'seat' : 'seats'}',
                    ),
                    _PassDetailRow(
                      label: 'Language Help',
                      value: registration.supportLanguage.nativeName,
                    ),
                    if (registration.contactInfo.isNotEmpty)
                      _PassDetailRow(label: 'Contact', value: registration.contactInfo),
                    if (registration.notes.isNotEmpty)
                      _PassDetailRow(label: 'Notes', value: registration.notes),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(
                            text:
                                'NotiLingo Pass ${registration.passCode} — ${content.title} (${communityClass.scheduleDay} ${communityClass.scheduleTime} at ${communityClass.venue})',
                          ),
                        );
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Pass details copied to clipboard'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      label: const Text('Copy Pass'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        onCancel();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: scheme.error,
                        side: BorderSide(color: scheme.error.withValues(alpha: 0.45)),
                      ),
                      icon: const Icon(Icons.close_rounded, size: 18),
                      label: const Text('Cancel Seat'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _PassDetailRow extends StatelessWidget {
  const _PassDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 108,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Crisp deterministic matrix graphic generated from the pass code (no external package needed).
class _DeterministicQrGraphic extends StatelessWidget {
  const _DeterministicQrGraphic({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(116, 116),
      painter: _MatrixPainter(code),
    );
  }
}

class _MatrixPainter extends CustomPainter {
  _MatrixPainter(this.code);

  final String code;

  @override
  void paint(Canvas canvas, Size size) {
    const grid = 13;
    final cell = size.width / grid;
    final paint = Paint()..color = AppColors.lightInk;
    final seed = code.codeUnits.fold<int>(17, (a, b) => (a * 31 + b) & 0x7FFFFFFF);

    void drawFinder(int ox, int oy) {
      for (var y = 0; y < 4; y++) {
        for (var x = 0; x < 4; x++) {
          final isBorder = x == 0 || y == 0 || x == 3 || y == 3;
          final isCenter = x >= 1 && x <= 2 && y >= 1 && y <= 2;
          if (isBorder || (isCenter && x == 1 && y == 1)) {
            canvas.drawRect(
              Rect.fromLTWH((ox + x) * cell, (oy + y) * cell, cell - 0.5, cell - 0.5),
              paint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(grid - 4, 0);
    drawFinder(0, grid - 4);

    for (var y = 0; y < grid; y++) {
      for (var x = 0; x < grid; x++) {
        final inTopLeft = x < 5 && y < 5;
        final inTopRight = x >= grid - 5 && y < 5;
        final inBottomLeft = x < 5 && y >= grid - 5;
        if (inTopLeft || inTopRight || inBottomLeft) continue;

        final hash = ((seed ^ (x * 73856093) ^ (y * 19349663)) & 0xFF);
        if (hash % 3 == 0 || (x == y && x % 2 == 0)) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(x * cell, y * cell, cell - 1, cell - 1),
              const Radius.circular(1.5),
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MatrixPainter oldDelegate) =>
      oldDelegate.code != code;
}
