import 'package:material_ui/material_ui.dart';

/// Breakpoints and layout helpers keeping NotiLingo crisp across phones,
/// foldables, tablets, and desktop web viewports.
class ResponsiveLayout {
  const ResponsiveLayout._();

  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1080;
  static const double maxContentWidth = 980;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static int gridColumns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= tabletBreakpoint) return 2;
    return 1;
  }

  static EdgeInsets pageHorizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 28);
    }
    if (width >= tabletBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 22);
    }
    return const EdgeInsets.symmetric(horizontal: 16);
  }
}

/// Centers content comfortably on large screens while remaining edge-to-edge on phones.
class ResponsiveCenter extends StatelessWidget {
  const ResponsiveCenter({
    super.key,
    required this.child,
    this.maxWidth = ResponsiveLayout.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Soft rounded icon tile used inside grouped menus, quick actions, and headers.
class TintedIconBox extends StatelessWidget {
  const TintedIconBox({
    super.key,
    required this.icon,
    required this.color,
    this.background,
    this.size = 40,
    this.iconSize = 20,
    this.radius = 12,
  });

  final IconData icon;
  final Color color;
  final Color? background;
  final double size;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = background ??
        (scheme.brightness == Brightness.dark
            ? color.withValues(alpha: 0.22)
            : color.withValues(alpha: 0.12));

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}
