/// 8pt spacing grid. Prefer these over magic numbers in layouts.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 40;
  static const double xxxl = 48;

  /// Minimum Material touch target edge length.
  static const double touchTarget = 48;

  /// Standard screen horizontal inset on compact widths.
  static const double screenPadding = md;

  /// Gap between poster/channel grid items.
  static const double gridGap = sm;
}
