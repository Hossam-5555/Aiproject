import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'adaptive_navigation.dart' show isCupertinoPlatform;

class AdaptiveIconButton extends StatelessWidget {
  const AdaptiveIconButton({
    super.key,
    required this.materialIcon,
    required this.cupertinoIcon,
    required this.onPressed,
    this.tooltip,
  });

  final IconData materialIcon;
  final IconData cupertinoIcon;
  final VoidCallback? onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) => isCupertinoPlatform
      ? CupertinoButton(
          padding: const EdgeInsetsDirectional.all(10),
          minimumSize: const Size.square(44),
          onPressed: onPressed,
          color: Theme.of(context).colorScheme.primary,
          child: Icon(cupertinoIcon, semanticLabel: tooltip),
        )
      : IconButton(
          onPressed: onPressed,
          tooltip: tooltip,
          icon: Icon(materialIcon),
        );
}

class AdaptiveIcon extends StatelessWidget {
  const AdaptiveIcon({
    super.key,
    required this.materialIcon,
    required this.cupertinoIcon,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final IconData materialIcon;
  final IconData cupertinoIcon;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Icon(
    isCupertinoPlatform ? cupertinoIcon : materialIcon,
    size: size,
    color: color,
    semanticLabel: semanticLabel,
  );
}

class AdaptiveSwitch extends StatelessWidget {
  const AdaptiveSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) => isCupertinoPlatform
      ? CupertinoSwitch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: Theme.of(context).colorScheme.primary,
        )
      : Switch(value: value, onChanged: onChanged);
}

class AdaptiveSegment<T extends Object> {
  const AdaptiveSegment({required this.value, required this.label});
  final T value;
  final String label;
}

class AdaptiveSegmentedControl<T extends Object> extends StatelessWidget {
  const AdaptiveSegmentedControl({
    super.key,
    required this.value,
    required this.segments,
    required this.onChanged,
  });

  final T value;
  final List<AdaptiveSegment<T>> segments;
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    if (isCupertinoPlatform) {
      return SizedBox(
        height: 48,
        child: CupertinoSlidingSegmentedControl<T>(
          groupValue: value,
          children: {
            for (final segment in segments)
              segment.value: Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
                child: Text(segment.label),
              ),
          },
          onValueChanged: (selected) {
            if (selected != null) onChanged?.call(selected);
          },
        ),
      );
    }
    return SegmentedButton<T>(
      segments: [
        for (final segment in segments)
          ButtonSegment<T>(value: segment.value, label: Text(segment.label)),
      ],
      selected: {value},
      onSelectionChanged: onChanged == null
          ? null
          : (selection) => onChanged!(selection.first),
    );
  }
}

class AdaptiveSlider extends StatelessWidget {
  const AdaptiveSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 1,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;

  @override
  Widget build(BuildContext context) => isCupertinoPlatform
      ? CupertinoSlider(
          value: value,
          onChanged: onChanged,
          min: min,
          max: max,
          activeColor: Theme.of(context).colorScheme.primary,
        )
      : Slider(value: value, onChanged: onChanged, min: min, max: max);
}

class AdaptiveActivityIndicator extends StatelessWidget {
  const AdaptiveActivityIndicator({super.key});

  @override
  Widget build(BuildContext context) => isCupertinoPlatform
      ? CupertinoActivityIndicator(color: Theme.of(context).colorScheme.primary)
      : const CircularProgressIndicator();
}

class AdaptiveAction {
  const AdaptiveAction({
    required this.label,
    required this.onPressed,
    this.isDestructive = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isDestructive;
}

Future<T?> showAdaptiveActionSheet<T>(
  BuildContext context, {
  required List<AdaptiveAction> actions,
  String? title,
  String? message,
  String cancelLabel = 'Cancel',
}) {
  if (isCupertinoPlatform) {
    return showCupertinoModalPopup<T>(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: title == null ? null : Text(title),
        message: message == null ? null : Text(message),
        actions: [
          for (final action in actions)
            CupertinoActionSheetAction(
              isDestructiveAction: action.isDestructive,
              onPressed: action.onPressed,
              child: Text(action.label),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(cancelLabel),
        ),
      ),
    );
  }

  return showModalBottomSheet<T>(
    context: context,
    builder: (context) => SafeArea(
      child: Wrap(
        children: [
          if (title != null)
            ListTile(
              title: Text(title),
              subtitle: message == null ? null : Text(message),
            ),
          for (final action in actions)
            ListTile(
              minVerticalPadding: 12,
              title: Text(
                action.label,
                style: action.isDestructive
                    ? TextStyle(color: Theme.of(context).colorScheme.error)
                    : null,
              ),
              onTap: action.onPressed,
            ),
          ListTile(
            minVerticalPadding: 12,
            title: Text(cancelLabel),
            onTap: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    ),
  );
}
