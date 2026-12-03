import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_spacing.dart';

class TrackSelectionSheet extends StatelessWidget {
  const TrackSelectionSheet({super.key, required this.title, required this.options, required this.selected, required this.onSelected});
  final String title;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(shrinkWrap: true, padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.lg), children: [
    Text(title, style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: AppSpacing.sm),
    for (final option in options) ListTile(minVerticalPadding: 12, title: Text(option), trailing: option == selected ? const Icon(Icons.check) : null, onTap: () { onSelected(option); Get.back(); }),
  ]));
}
