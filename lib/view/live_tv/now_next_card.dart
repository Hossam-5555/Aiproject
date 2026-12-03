import 'package:flutter/material.dart';

import '../../data/models/channel.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';

class NowNextCard extends StatelessWidget {
  const NowNextCard({super.key, required this.channel});
  final Channel? channel;

  @override
  Widget build(BuildContext context) {
    final item = channel;
    if (item == null) return const EmptyState(title: 'No current program', message: 'Program information will appear here.');
    return Card(child: Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(item.name, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        Text('NOW  ${item.nowTitle}', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: AppSpacing.xs),
        LinearProgressIndicator(value: item.nowProgress.clamp(0, 1)),
        const SizedBox(height: AppSpacing.sm),
        Text('NEXT  Coming Up', style: Theme.of(context).textTheme.bodySmall),
      ]),
    ));
  }
}
