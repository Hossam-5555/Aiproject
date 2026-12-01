import 'package:flutter/material.dart';

import '../../core/mock/mock_data.dart';
import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/category_chips.dart';
import '../../core/widgets/channel_tile.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/skeleton_box.dart';
import '../live_tv/epg_screen.dart';

/// Live channel browser with categories, favorites, and a now/next summary.
class LiveTvScreen extends StatefulWidget {
  const LiveTvScreen({super.key});

  @override
  State<LiveTvScreen> createState() => _LiveTvScreenState();
}

enum _ListState { loading, ready, empty, error }

class _LiveTvScreenState extends State<LiveTvScreen> {
  String _category = 'All';
  late List<Channel> _channels;
  _ListState _state = _ListState.ready;

  @override
  void initState() {
    super.initState();
    _channels = MockData.channels;
  }

  Future<void> _refresh() async {
    setState(() => _state = _ListState.loading);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (mounted) {
      setState(
        () => _state = _channels.isEmpty ? _ListState.empty : _ListState.ready,
      );
    }
  }

  void _toggleFavorite(Channel channel) {
    setState(() {
      _channels = _channels
          .map(
            (item) => item.id == channel.id
                ? item.copyWith(isFavorite: !item.isFavorite)
                : item,
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final channels = _category == 'All'
        ? _channels
        : _channels.where((channel) => channel.group == _category).toList();
    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _CategoryHeader(
            category: _category,
            onChanged: (value) => setState(() => _category = value),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  title: 'Now and next',
                  actionLabel: 'Guide',
                  onAction: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const EpgScreen()),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _NowNextCard(channel: channels.isEmpty ? null : channels.first),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(
                  title: 'Channels',
                  actionLabel: 'Refresh',
                  onAction: _refresh,
                ),
              ],
            ),
          ),
        ),
        if (_state == _ListState.loading)
          SliverPadding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.md),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, index) => const Padding(
                  padding: EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
                  child: SkeletonBox(height: 72),
                ),
                childCount: 5,
              ),
            ),
          ),
        if (_state == _ListState.error)
          const SliverFillRemaining(
            child: ErrorState(message: 'The channel list could not be loaded.'),
          ),
        if (_state == _ListState.empty || channels.isEmpty)
          const SliverFillRemaining(
            child: EmptyState(
              title: 'No channels found',
              message: 'Try another category or add a source.',
            ),
          ),
        if (_state == _ListState.ready && channels.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              0,
              AppSpacing.md,
              AppSpacing.md,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, index) => Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: AppSpacing.sm,
                  ),
                  child: ChannelTile(
                    channel: channels[index],
                    onFavorite: () => _toggleFavorite(channels[index]),
                  ),
                ),
                childCount: channels.length,
              ),
            ),
          ),
      ],
    );
  }
}

class _CategoryHeader extends SliverPersistentHeaderDelegate {
  _CategoryHeader({required this.category, required this.onChanged});
  final String category;
  final ValueChanged<String> onChanged;

  @override
  double get minExtent => 58;
  @override
  double get maxExtent => 58;
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => Container(
    color: ColorScheme.of(context).surface,
    padding: const EdgeInsetsDirectional.fromSTEB(
      AppSpacing.md,
      AppSpacing.sm,
      0,
      AppSpacing.sm,
    ),
    child: CategoryChips(
      categories: ['All', ...MockData.channelGroups],
      selected: category,
      onSelected: onChanged,
    ),
  );
  @override
  bool shouldRebuild(covariant _CategoryHeader oldDelegate) =>
      oldDelegate.category != category;
}

class _NowNextCard extends StatelessWidget {
  const _NowNextCard({required this.channel});
  final Channel? channel;

  @override
  Widget build(BuildContext context) {
    if (channel == null) {
      return const EmptyState(
        title: 'No current program',
        message: 'Program information will appear here.',
      );
    }
    final current = MockData.currentProgram(channel!.id);
    final next = MockData.nextProgram(channel!.id);
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(channel!.name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'NOW  ${current?.title ?? channel!.nowPlaying ?? 'Program guide'}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.xs),
            LinearProgressIndicator(value: channel!.progress),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'NEXT  ${next?.title ?? 'Up next'}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
