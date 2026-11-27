import 'package:flutter/material.dart';

/// Available visual theme presets for Vaddi Pro.
enum AppThemePreset {
  trustTeal('Trust Teal'),
  royalNavy('Royal Navy'),
  midnightEmerald('Midnight Emerald');

  const AppThemePreset(this.label);
  final String label;
}

/// Semantic colors for financial states, always paired with icons/labels.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.warning,
    required this.error,
    required this.border,
    required this.secondaryText,
  });

  final Color success;
  final Color warning;
  final Color error;
  final Color border;
  final Color secondaryText;

  @override
  AppSemanticColors copyWith({
    Color? success,
    Color? warning,
    Color? error,
    Color? border,
    Color? secondaryText,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      border: border ?? this.border,
      secondaryText: secondaryText ?? this.secondaryText,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      border: Color.lerp(border, other.border, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
    );
  }
}

/// Material 3 Indian Fintech design system for Vaddi Pro.
class AppTheme {
  AppTheme._();

  static const TextStyle tabularNumericStyle = TextStyle(
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static ThemeData build({
    required AppThemePreset preset,
    required Brightness brightness,
  }) {
    final isMidnight = preset == AppThemePreset.midnightEmerald;
    final effectiveBrightness =
        isMidnight ? Brightness.dark : brightness;

    final (
      Color primary,
      Color secondary,
      Color scaffoldBg,
      Color surfaceColor,
      Color borderColor,
      Color secondaryTextColor,
    ) = switch (preset) {
      AppThemePreset.trustTeal => effectiveBrightness == Brightness.light
          ? (
              const Color(0xFF0F766E),
              const Color(0xFF14B8A6),
              const Color(0xFFF8FAFC),
              const Color(0xFFFFFFFF),
              const Color(0xFFE2E8F0),
              const Color(0xFF64748B),
            )
          : (
              const Color(0xFF14B8A6),
              const Color(0xFF0D9488),
              const Color(0xFF0F172A),
              const Color(0xFF1E293B),
              const Color(0xFF334155),
              const Color(0xFF94A3B8),
            ),
      AppThemePreset.royalNavy => effectiveBrightness == Brightness.light
          ? (
              const Color(0xFF142B4A),
              const Color(0xFF2563EB),
              const Color(0xFFF8FAFC),
              const Color(0xFFFFFFFF),
              const Color(0xFFE2E8F0),
              const Color(0xFF64748B),
            )
          : (
              const Color(0xFF60A5FA),
              const Color(0xFF2563EB),
              const Color(0xFF0B1324),
              const Color(0xFF132038),
              const Color(0xFF233554),
              const Color(0xFF94A3B8),
            ),
      AppThemePreset.midnightEmerald => (
          const Color(0xFF10B981),
          const Color(0xFF065F46),
          const Color(0xFF0B1714),
          const Color(0xFF11241F),
          const Color(0xFF1E3A33),
          const Color(0xFF94A3B8),
        ),
    };

    final colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      secondary: secondary,
      brightness: effectiveBrightness,
      surface: surfaceColor,
    );

    const semanticLight = AppSemanticColors(
      success: Color(0xFF15803D),
      warning: Color(0xFFD97706),
      error: Color(0xFFDC2626),
      border: Color(0xFFE2E8F0),
      secondaryText: Color(0xFF64748B),
    );

    final semanticDark = AppSemanticColors(
      success: const Color(0xFF22C55E),
      warning: const Color(0xFFF59E0B),
      error: const Color(0xFFF87171),
      border: borderColor,
      secondaryText: secondaryTextColor,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      extensions: [
        effectiveBrightness == Brightness.light ? semanticLight : semanticDark,
      ],
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor),
        ),
        color: surfaceColor,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
