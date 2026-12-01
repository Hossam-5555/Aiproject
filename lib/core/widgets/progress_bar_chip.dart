import 'package:flutter/material.dart';

/// Compact progress indicator suitable for a now-playing or watch tile.
class ProgressBarChip extends StatelessWidget {
  const ProgressBarChip({super.key, required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 56,
    child: LinearProgressIndicator(
      value: progress.clamp(0, 1),
      minHeight: 4,
      borderRadius: BorderRadius.circular(4),
    ),
  );
}
