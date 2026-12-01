import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App-wide text styles built from Plus Jakarta Sans.
///
/// Tabular figures are enabled on label styles used for EPG / seek times.
abstract final class AppTypography {
  static TextTheme textTheme(Brightness brightness) {
    final base = brightness == Brightness.dark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;

    final themed = GoogleFonts.plusJakartaSansTextTheme(base);

    return themed.copyWith(
      displayLarge: themed.displayLarge?.copyWith(fontWeight: FontWeight.w700),
      displayMedium: themed.displayMedium?.copyWith(fontWeight: FontWeight.w700),
      displaySmall: themed.displaySmall?.copyWith(fontWeight: FontWeight.w600),
      titleLarge: themed.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      titleMedium: themed.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      titleSmall: themed.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      bodyLarge: themed.bodyLarge?.copyWith(fontWeight: FontWeight.w400),
      bodyMedium: themed.bodyMedium?.copyWith(fontWeight: FontWeight.w400),
      bodySmall: themed.bodySmall?.copyWith(fontWeight: FontWeight.w400),
      labelLarge: _tabular(themed.labelLarge),
      labelMedium: _tabular(themed.labelMedium),
      labelSmall: _tabular(themed.labelSmall),
    );
  }

  static TextStyle? _tabular(TextStyle? style) {
    return style?.copyWith(
      fontWeight: FontWeight.w500,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}
