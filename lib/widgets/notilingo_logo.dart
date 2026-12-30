import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Resolution-independent NotiLingo vector logo mark.
///
/// Features two interlocking speech-bubble notice cards bridging royal blue,
/// pure white, and community leaf green.
class NotiLingoLogoMark extends StatelessWidget {
  const NotiLingoLogoMark({
    super.key,
    this.size = 38,
    this.rounded = true,
  });

  final double size;
  final bool rounded;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.royalBlue,
            AppColors.skyBlue,
            AppColors.leafGreen,
          ],
        ),
        borderRadius: rounded ? BorderRadius.circular(size * 0.28) : null,
        boxShadow: [
          BoxShadow(
            color: AppColors.royalBlue.withValues(alpha: 0.18),
            blurRadius: size * 0.25,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: CustomPaint(
        size: Size.square(size),
        painter: const _LogoGlyphPainter(),
      ),
    );
  }
}

class _LogoGlyphPainter extends CustomPainter {
  const _LogoGlyphPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final whiteFill = Paint()
      ..color = AppColors.pureWhite
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final mintFill = Paint()
      ..color = AppColors.mintSoft
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final greenAccent = Paint()
      ..color = AppColors.leafGreen
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final blueLine = Paint()
      ..color = AppColors.royalBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.055
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Back speech bubble (community reply / translation) — soft mint white
    final backBubble = RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.34, s * 0.34, s * 0.46, s * 0.38),
      Radius.circular(s * 0.11),
    );
    canvas.drawRRect(backBubble, mintFill);

    final backTail = Path()
      ..moveTo(s * 0.67, s * 0.70)
      ..lineTo(s * 0.77, s * 0.80)
      ..lineTo(s * 0.75, s * 0.66)
      ..close();
    canvas.drawPath(backTail, mintFill);

    // Front speech bubble (community notice card) — crisp pure white
    final frontBubble = RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.20, s * 0.20, s * 0.48, s * 0.40),
      Radius.circular(s * 0.11),
    );
    canvas.drawRRect(frontBubble, whiteFill);

    final frontTail = Path()
      ..moveTo(s * 0.26, s * 0.56)
      ..lineTo(s * 0.23, s * 0.69)
      ..lineTo(s * 0.36, s * 0.58)
      ..close();
    canvas.drawPath(frontTail, whiteFill);

    // Notice lines inside front card (royal blue)
    canvas.drawLine(
      Offset(s * 0.30, s * 0.34),
      Offset(s * 0.57, s * 0.34),
      blueLine,
    );
    canvas.drawLine(
      Offset(s * 0.30, s * 0.46),
      Offset(s * 0.48, s * 0.46),
      blueLine,
    );

    // Leaf / growth accent on bottom-right bubble (community green)
    final leaf = Path()
      ..moveTo(s * 0.51, s * 0.62)
      ..quadraticBezierTo(s * 0.53, s * 0.46, s * 0.69, s * 0.46)
      ..quadraticBezierTo(s * 0.67, s * 0.62, s * 0.51, s * 0.62)
      ..close();
    canvas.drawPath(leaf, greenAccent);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Two-tone horizontal brand wordmark: "Noti" (blue) + "Lingo" (green).
class NotiLingoWordmark extends StatelessWidget {
  const NotiLingoWordmark({
    super.key,
    this.fontSize = 20,
    this.onDark = false,
  });

  final double fontSize;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final isDark = onDark || Theme.of(context).brightness == Brightness.dark;
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
          height: 1.05,
        ),
        children: [
          TextSpan(
            text: 'Noti',
            style: TextStyle(
              color: onDark
                  ? AppColors.pureWhite
                  : (isDark ? AppColors.darkBlue : AppColors.royalBlue),
            ),
          ),
          TextSpan(
            text: 'Lingo',
            style: TextStyle(
              color: onDark
                  ? const Color(0xFFBDF5DB)
                  : (isDark ? AppColors.darkGreen : AppColors.leafGreen),
            ),
          ),
        ],
      ),
    );
  }
}
