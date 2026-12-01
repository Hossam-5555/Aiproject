import 'package:flutter/material.dart';

import '../../core/mock/mock_data.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/category_chips.dart';
import '../../core/widgets/channel_tile.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/live_badge.dart';
import '../../core/widgets/poster_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/progress_bar_chip.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/skeleton_box.dart';
import '../../core/widgets/source_card.dart';

/// Debug catalog of every shared component and list state.
class DesignShowcaseScreen extends StatefulWidget {
  const DesignShowcaseScreen({super.key});

  @override
  State<DesignShowcaseScreen> createState() => _DesignShowcaseScreenState();
}

class _DesignShowcaseScreenState extends State<DesignShowcaseScreen> {
  String _category = 'All';
  bool _loading = false;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Design showcase')),
    body: ListView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      children: [
        const SectionHeader(title: 'Content widgets'),
        const SizedBox(height: AppSpacing.sm),
        CategoryChips(
          categories: const ['All', 'News', 'Movies'],
          selected: _category,
          onSelected: (value) => setState(() => _category = value),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(child: PosterCard.fromMovie(MockData.movies.first)),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: PosterCard(
                title: 'Loading poster',
                subtitle: 'Skeleton example',
                progress: .5,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        ChannelTile(channel: MockData.channels.first, onFavorite: () {}),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            const LiveBadge(),
            const SizedBox(width: AppSpacing.sm),
            ProgressBarChip(progress: .62),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'ProgressBarChip',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Actions and sources'),
        const SizedBox(height: AppSpacing.sm),
        PrimaryButton(label: 'Primary action', onPressed: () {}),
        const SizedBox(height: AppSpacing.sm),
        PrimaryButton(
          label: 'Loading action',
          isLoading: true,
          onPressed: () {},
        ),
        const SizedBox(height: AppSpacing.sm),
        SourceCard(
          source: MockData.sources.first,
          onTap: () {},
          onDelete: () {},
        ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Loading state'),
        const SizedBox(height: AppSpacing.sm),
        SwitchListTile(
          title: const Text('Show loading state'),
          value: _loading,
          onChanged: (value) => setState(() => _loading = value),
        ),
        if (_loading)
          const Column(
            children: [
              SkeletonBox(height: 18),
              SizedBox(height: AppSpacing.sm),
              SkeletonBox(height: 72),
              SizedBox(height: AppSpacing.sm),
              SkeletonBox(height: 72),
            ],
          ),
        if (!_loading)
          const Text('Toggle the switch to preview loading placeholders.'),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Empty state'),
        const SizedBox(height: AppSpacing.sm),
        const EmptyState(
          title: 'Nothing here yet',
          message: 'This is the shared empty-list presentation.',
          icon: Icons.inbox_outlined,
        ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Error state'),
        const SizedBox(height: AppSpacing.sm),
        ErrorState(
          title: 'Unable to load content',
          message: 'This is the shared recoverable error presentation.',
          onRetry: () {},
        ),
      ],
    ),
  );
}
