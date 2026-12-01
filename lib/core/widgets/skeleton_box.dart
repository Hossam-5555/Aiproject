import 'package:flutter/material.dart';

import '../theme/app_radius.dart';

/// Neutral loading block used to build skeleton list and grid states.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius = AppRadius.borderSm,
  });
  final double? width;
  final double height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: ColorScheme.of(context).surfaceContainerHighest,
      borderRadius: borderRadius,
    ),
  );
}
