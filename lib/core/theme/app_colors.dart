import 'package:flutter/material.dart';

/// Seed and semantic color tokens for the IPTV design shell.
///
/// Change [seed] to re-tint the whole app via [ColorScheme.fromSeed].
abstract final class AppColors {
  /// Calm teal/cyan seed used by both light and dark ColorSchemes.
  static const Color seed = Color(0xFF0D9488);

  /// Live / on-air success accent (semantic, not scheme-derived).
  static const Color live = Color(0xFF22C55E);

  /// Connection / load failure accent.
  static const Color failed = Color(0xFFEF4444);

  /// Muted secondary text/icons when ColorScheme.onSurfaceVariant is too strong.
  static const Color mutedLight = Color(0xFF64748B);
  static const Color mutedDark = Color(0xFF94A3B8);

  /// Elevated surface steps beyond ColorScheme.surfaceContainer*.
  static const Color surfaceLowLight = Color(0xFFF1F5F9);
  static const Color surfaceMidLight = Color(0xFFE2E8F0);
  static const Color surfaceHighLight = Color(0xFFCBD5E1);

  static const Color surfaceLowDark = Color(0xFF0F172A);
  static const Color surfaceMidDark = Color(0xFF1E293B);
  static const Color surfaceHighDark = Color(0xFF334155);

  static Color muted(Brightness brightness) =>
      brightness == Brightness.dark ? mutedDark : mutedLight;

  static Color surfaceLow(Brightness brightness) =>
      brightness == Brightness.dark ? surfaceLowDark : surfaceLowLight;

  static Color surfaceMid(Brightness brightness) =>
      brightness == Brightness.dark ? surfaceMidDark : surfaceMidLight;

  static Color surfaceHigh(Brightness brightness) =>
      brightness == Brightness.dark ? surfaceHighDark : surfaceHighLight;
}
