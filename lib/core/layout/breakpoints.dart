import 'package:flutter/widgets.dart';

/// Layout width breakpoints (Material adaptive guidance).
abstract final class Breakpoints {
  /// Phone portrait and narrow windows.
  static const double compact = 600;

  /// Large phones / small tablets.
  static const double medium = 840;

  /// Tablets and wider.
  static const double expanded = 840;

  static bool isCompact(double width) => width < compact;

  static bool isMedium(double width) => width >= compact && width < medium;

  static bool isExpanded(double width) => width >= expanded;

  /// Poster grid columns: 2 phone, 3 medium, 4+ expanded.
  static int posterColumns(double width) {
    if (isExpanded(width)) return 4;
    if (isMedium(width)) return 3;
    return 2;
  }
}

/// Convenience wrapper that rebuilds children from [LayoutBuilder] width.
class AdaptiveBuilder extends StatelessWidget {
  const AdaptiveBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, BoxConstraints constraints)
      builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: builder);
  }
}
