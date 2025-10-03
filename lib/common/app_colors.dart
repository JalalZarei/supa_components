import 'package:flutter/material.dart';

/// Shadcn-style color tokens for Flutter
/// All components should use these tokens to match Shadcn UI.

class AppColors {
  /// Light mode
  static const light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF000000), // main color for primary buttons/text
    onPrimary: Color(0xFFFFFFFF), // text/icons on primary
    secondary: Color(0xFFF4F4F5), // muted backgrounds, cards
    onSecondary: Color(0xFF18181B),
    tertiary: Color(0xFFE5E5E5), // subtle backgrounds/hover
    onTertiary: Color(0xFF18181B),
    surface: Color(0xFFFFFFFF), // main app background (instead of background)
    onSurface: Color(0xFF18181B),
    error: Color(0xFFEF4444), // destructive/error actions
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFFD4D4D8), // borders
    shadow: Color(0xFF000000), // shadow color
    inverseSurface: Color(0xFF18181B),
    inversePrimary: Color(0xFFFFFFFF),
  );

  /// Dark mode
  static const dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF000000),
    secondary: Color(0xFF27272A),
    onSecondary: Color(0xFFFFFFFF),
    tertiary: Color(0xFF3F3F46),
    onTertiary: Color(0xFFFFFFFF),
    surface: Color(0xFF18181B),
    onSurface: Color(0xFFF4F4F5),
    error: Color(0xFFEF4444),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF3F3F46),
    shadow: Color(0xFF000000),
    inverseSurface: Color(0xFFF4F4F5),
    inversePrimary: Color(0xFF000000),
  );
}

/// Extra semantic tokens similar to shadcn/ui (foreground, muted, card, etc.)
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  final Color foreground; // default text
  final Color muted; // subtle text
  final Color card; // card background
  final Color cardForeground; // text on card
  final Color border; // dividers/borders
  final Color accent; // accent/brand

  const AppThemeTokens({
    required this.foreground,
    required this.muted,
    required this.card,
    required this.cardForeground,
    required this.border,
    required this.accent,
  });

  static AppThemeTokens light(ColorScheme colors) => AppThemeTokens(
    foreground: colors.onSurface,
    muted: colors.onSurface.withValues(alpha: 0.6),
    card: colors.surface,
    cardForeground: colors.onSurface,
    border: colors.outline,
    accent: colors.primary,
  );

  static AppThemeTokens dark(ColorScheme colors) => AppThemeTokens(
    foreground: colors.onSurface,
    muted: colors.onSurface.withValues(alpha: 0.7),
    card: colors.surface,
    cardForeground: colors.onSurface,
    border: colors.outline,
    accent: colors.primary,
  );

  @override
  ThemeExtension<AppThemeTokens> copyWith({
    Color? foreground,
    Color? muted,
    Color? card,
    Color? cardForeground,
    Color? border,
    Color? accent,
  }) {
    return AppThemeTokens(
      foreground: foreground ?? this.foreground,
      muted: muted ?? this.muted,
      card: card ?? this.card,
      cardForeground: cardForeground ?? this.cardForeground,
      border: border ?? this.border,
      accent: accent ?? this.accent,
    );
  }

  @override
  ThemeExtension<AppThemeTokens> lerp(
    ThemeExtension<AppThemeTokens>? other,
    double t,
  ) {
    if (other is! AppThemeTokens) return this;
    Color lerpColor(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppThemeTokens(
      foreground: lerpColor(foreground, other.foreground),
      muted: lerpColor(muted, other.muted),
      card: lerpColor(card, other.card),
      cardForeground: lerpColor(cardForeground, other.cardForeground),
      border: lerpColor(border, other.border),
      accent: lerpColor(accent, other.accent),
    );
  }
}
