import 'package:flutter/material.dart';

class TmsColors {
  static const paper = Color(0xFFF7F2E7);
  static const paperDeep = Color(0xFFEFE6D3);
  static const ink = Color(0xFF26221B);
  static const inkSoft = Color(0xFF5C5445);
  static const teal = Color(0xFF1F4E4A);
  static const tealSoft = Color(0xFFE1ECE9);
  static const gold = Color(0xFFB5822E);
  static const goldSoft = Color(0xFFF4E7CC);
  static const clay = Color(0xFF9C4A32);
  static const green = Color(0xFF3E6B45);
  static const line = Color(0xFFDED3BC);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: TmsColors.teal,
    brightness: Brightness.light,
    surface: TmsColors.paper,
    primary: TmsColors.teal,
    secondary: TmsColors.gold,
  ).copyWith(
    surface: TmsColors.paper,
    onSurface: TmsColors.ink,
    outline: TmsColors.line,
    outlineVariant: TmsColors.line,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: const Color(0xFFFCF9F1),
    surfaceContainer: TmsColors.paperDeep,
    surfaceContainerHigh: const Color(0xFFE8DDC6),
    primaryContainer: TmsColors.tealSoft,
    onPrimaryContainer: TmsColors.teal,
    secondaryContainer: TmsColors.goldSoft,
    onSecondaryContainer: const Color(0xFF5B4113),
  );

  const serif = 'serif';
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: TmsColors.paper,
  );

  return base.copyWith(
    textTheme: base.textTheme.copyWith(
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontFamily: serif,
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
        letterSpacing: -0.3,
      ),
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontFamily: serif,
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontFamily: serif,
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: TmsColors.ink,
      ),
      bodyLarge: base.textTheme.bodyLarge?.copyWith(
        color: TmsColors.ink,
        height: 1.45,
      ),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(
        color: TmsColors.inkSoft,
        height: 1.4,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: TmsColors.paper,
      foregroundColor: TmsColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: serif,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFFFCF9F1),
      indicatorColor: TmsColors.tealSoft,
      elevation: 0,
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? TmsColors.teal
              : TmsColors.inkSoft,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFFFCF9F1),
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: TmsColors.line),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: TmsColors.teal,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 50),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: TmsColors.teal,
        side: const BorderSide(color: TmsColors.teal),
        minimumSize: const Size(0, 46),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: TmsColors.teal),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: const Color(0xFFFCF9F1),
      selectedColor: TmsColors.tealSoft,
      side: const BorderSide(color: TmsColors.line),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      labelStyle: const TextStyle(
        color: TmsColors.ink,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
      checkmarkColor: TmsColors.teal,
    ),
    dividerTheme: const DividerThemeData(color: TmsColors.line, thickness: 1),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: TmsColors.ink,
      contentTextStyle: const TextStyle(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: TmsColors.teal,
      linearTrackColor: TmsColors.paperDeep,
      circularTrackColor: TmsColors.paperDeep,
    ),
  );
}

/// Small section label used on cards.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
        color: color ?? TmsColors.gold,
      ),
    );
  }
}

/// A rounded chip that shows a short status or label.
class Pill extends StatelessWidget {
  const Pill(
    this.text, {
    super.key,
    this.background = TmsColors.tealSoft,
    this.foreground = TmsColors.teal,
    this.icon,
  });

  final String text;
  final Color background;
  final Color foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
