import 'package:flutter/material.dart';

import '../../core/mock/mock_data.dart';
import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/live_badge.dart';
import '../../core/widgets/skeleton_box.dart';

/// Horizontal time-grid guide for the mock live channel catalog.
class EpgScreen extends StatefulWidget {
  const EpgScreen({super.key});

  @override
  State<EpgScreen> createState() => _EpgScreenState();
}

enum _GuideState { ready, loading, empty, error }

class _EpgScreenState extends State<EpgScreen> {
  _GuideState _state = _GuideState.ready;

  Future<void> _reload() async {
    setState(() => _state = _GuideState.loading);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (mounted) {
      setState(
        () => _state = MockData.epg.isEmpty
            ? _GuideState.empty
            : _GuideState.ready,
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Program guide'),
      actions: [
        IconButton(
          onPressed: _reload,
          icon: const Icon(Icons.refresh),
          tooltip: 'Refresh',
        ),
      ],
    ),
    body: _buildBody(context),
  );

  Widget _buildBody(BuildContext context) {
    if (_state == _GuideState.loading) {
      return ListView.separated(
        padding: const EdgeInsetsDirectional.all(AppSpacing.md),
        itemCount: 6,
        separatorBuilder: (context, index) =>
            const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) => const SkeletonBox(height: 88),
      );
    }
    if (_state == _GuideState.error) {
      return const ErrorState(
        message: 'The program guide could not be loaded.',
        onRetry: null,
      );
    }
    if (_state == _GuideState.empty || MockData.epg.isEmpty) {
      return const EmptyState(
        title: 'No guide data',
        message: 'Program information will appear when a source is available.',
      );
    }
    return ListView.builder(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.lg),
      itemCount: MockData.channels.length,
      itemBuilder: (_, index) => _GuideRow(channel: MockData.channels[index]),
    );
  }
}

class _GuideRow extends StatelessWidget {
  const _GuideRow({required this.channel});
  final Channel channel;

  @override
  Widget build(BuildContext context) {
    final entries = MockData.epgForChannel(channel.id).take(5).toList();
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  child: Text(channel.name.substring(0, 1)),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    channel.name,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                if (MockData.currentProgram(channel.id) != null)
                  const LiveBadge(),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          SizedBox(
            height: 86,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.md,
              ),
              itemCount: entries.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(width: AppSpacing.xs),
              itemBuilder: (_, index) => _ProgramCell(
                entry: entries[index],
                current:
                    MockData.currentProgram(channel.id)?.id ==
                    entries[index].id,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgramCell extends StatelessWidget {
  const _ProgramCell({required this.entry, required this.current});
  final EpgEntry entry;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    final width = current ? 190.0 : 150.0;
    return Container(
      width: width,
      padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: current
            ? scheme.secondaryContainer
            : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: current ? Border.all(color: scheme.primary) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            entry.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(
            '${_time(entry.start)} – ${_time(entry.end)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  String _time(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
}
