import 'package:flutter/material.dart';

class TmsColors {
  // Notion canvas / surface
  static const paper = Color(0xFFF6F5F4); // canvas-soft
  static const paperDeep = Color(0xFFEDECEA); // deeper off-white
  static const surface = Color(0xFFFFFFFF);
  // Text
  static const ink = Color(0xFF000000);
  static const inkSoft = Color(0xFF31302E); // ink-secondary
  static const inkMuted = Color(0xFF615D59); // stone
  static const inkFaint = Color(0xFFA39E98); // ash
  // Structural accent (the single blue)
  static const teal = Color(0xFF0075DE); // primary
  static const tealSoft = Color(0xFFDDEBF7); // light blue tint
  // Decorative sticker accents
  static const gold = Color(0xFFDD5B00); // sticker orange
  static const goldSoft = Color(0xFFFCE8D8);
  static const clay = Color(0xFF793400); // deep orange
  static const green = Color(0xFF1AAE39); // sticker green
  static const greenSoft = Color(0xFFE6F4E8); // light green tint
  static const purple = Color(0xFFD6B6F6); // sticker purple
  static const pink = Color(0xFFFF64C8); // sticker pink
  static const tealAccent = Color(0xFF2A9D99); // sticker teal
  // Borders
  static const line = Color(0xFFE6E6E6); // hairline
  static const hairline = Color(0xFFE6E6E6);
  static const primaryActive = Color(0xFF005BAB);
  static const secondary = Color(0xFF213183); // deep indigo hero
  static const onPrimary = Color(0xFFFFFFFF);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: TmsColors.teal,
    brightness: Brightness.light,
    surface: TmsColors.surface,
    primary: TmsColors.teal,
    secondary: TmsColors.gold,
  ).copyWith(
    surface: TmsColors.surface,
    onSurface: TmsColors.ink,
    outline: TmsColors.line,
    outlineVariant: TmsColors.line,
    surfaceContainerLowest: TmsColors.surface,
    surfaceContainerLow: TmsColors.paper,
    surfaceContainer: TmsColors.paperDeep,
    surfaceContainerHigh: TmsColors.paperDeep,
    primaryContainer: TmsColors.tealSoft,
    onPrimaryContainer: TmsColors.teal,
    secondaryContainer: TmsColors.goldSoft,
    onSecondaryContainer: TmsColors.clay,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: TmsColors.paper,
    fontFamily: null,
  );

  return base.copyWith(
    textTheme: base.textTheme.copyWith(
      displayLarge: base.textTheme.displayLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
        letterSpacing: -2.125,
        height: 1.0,
      ),
      displayMedium: base.textTheme.displayMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
        letterSpacing: -1.875,
        height: 1.04,
      ),
      headlineLarge: base.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
        letterSpacing: -1.0,
        height: 1.1,
      ),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
        letterSpacing: -0.625,
        height: 1.23,
      ),
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: TmsColors.ink,
        letterSpacing: -0.25,
        height: 1.27,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: TmsColors.ink,
        letterSpacing: -0.125,
        height: 1.4,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: TmsColors.ink,
      ),
      bodyLarge: base.textTheme.bodyLarge?.copyWith(
        color: TmsColors.ink,
        height: 1.5,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(
        color: TmsColors.inkSoft,
        height: 1.33,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: base.textTheme.bodySmall?.copyWith(
        color: TmsColors.inkMuted,
        height: 1.43,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w500,
        color: TmsColors.ink,
        letterSpacing: 0,
      ),
      labelSmall: base.textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: TmsColors.inkMuted,
        letterSpacing: 0.125,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: TmsColors.surface,
      foregroundColor: TmsColors.ink,
      elevation: 0,
      iconTheme: IconThemeData(color: TmsColors.teal),
      actionsIconTheme: IconThemeData(color: TmsColors.teal),
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: TmsColors.ink,
        letterSpacing: -0.125,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: TmsColors.surface,
      indicatorColor: TmsColors.tealSoft,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? TmsColors.teal
              : TmsColors.inkMuted,
        ),
      ),
      elevation: 0,
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? TmsColors.teal
              : TmsColors.inkMuted,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: TmsColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: TmsColors.line),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: TmsColors.teal,
        foregroundColor: TmsColors.onPrimary,
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
        textStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: TmsColors.ink,
        backgroundColor: TmsColors.surface,
        side: const BorderSide(color: TmsColors.line),
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
        textStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: TmsColors.teal),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: TmsColors.surface,
      selectedColor: TmsColors.tealSoft,
      side: const BorderSide(color: TmsColors.line),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
      labelStyle: const TextStyle(
        color: TmsColors.ink,
        fontWeight: FontWeight.w500,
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
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: TmsColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(4)),
        borderSide: BorderSide(color: Color(0xFFDDDDDD)),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(4)),
        borderSide: BorderSide(color: Color(0xFFDDDDDD)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(4)),
        borderSide: BorderSide(color: TmsColors.teal),
      ),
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
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.125,
        color: color ?? TmsColors.inkMuted,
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
        borderRadius: BorderRadius.circular(9999),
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
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
