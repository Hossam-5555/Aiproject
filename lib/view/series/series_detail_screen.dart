import 'package:flutter/material.dart';

import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/live_badge.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';

/// Series details with season selection and mock episode playback rows.
class SeriesDetailScreen extends StatefulWidget {
  const SeriesDetailScreen({super.key, required this.series});
  final Series series;

  @override
  State<SeriesDetailScreen> createState() => _SeriesDetailScreenState();
}

class _SeriesDetailScreenState extends State<SeriesDetailScreen> {
  late int _season;
  bool _expanded = false;
  bool _favorite = false;

  @override
  void initState() {
    super.initState();
    _season = widget.series.seasons.first;
  }

  @override
  Widget build(BuildContext context) {
    final series = widget.series;
    final episodes = series.episodes
        .where((episode) => episode.season == _season)
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(series.title)),
      body: ListView(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.xl),
        children: [
          AspectRatio(
            aspectRatio: 16 / 8,
            child: Container(
              color: ColorScheme.of(context).primaryContainer,
              child: Center(
                child: Icon(
                  Icons.video_library_outlined,
                  size: 64,
                  color: ColorScheme.of(context).onPrimaryContainer,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        series.title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _favorite = !_favorite),
                      icon: Icon(
                        _favorite ? Icons.favorite : Icons.favorite_border,
                      ),
                      tooltip: 'Favorite',
                    ),
                  ],
                ),
                Row(
                  children: [
                    LiveBadge(label: series.category),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      '${series.year} • ${series.rating.toStringAsFixed(1)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  label: 'Play first episode',
                  icon: Icons.play_arrow,
                  onPressed: episodes.isEmpty ? null : () {},
                ),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(
                  title: 'Synopsis',
                  actionLabel: _expanded ? 'Less' : 'More',
                  onAction: () => setState(() => _expanded = !_expanded),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  series.synopsis,
                  maxLines: _expanded ? null : 3,
                  overflow: _expanded
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<int>(
                  initialValue: _season,
                  decoration: const InputDecoration(labelText: 'Season'),
                  items: [
                    for (final season in series.seasons)
                      DropdownMenuItem(
                        value: season,
                        child: Text('Season $season'),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _season = value);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                const SectionHeader(title: 'Episodes'),
                if (episodes.isEmpty)
                  const EmptyState(
                    title: 'No episodes',
                    message: 'This season has no mock episodes yet.',
                  )
                else ...[
                  for (final episode in episodes)
                    _EpisodeTile(episode: episode),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EpisodeTile extends StatelessWidget {
  const _EpisodeTile({required this.episode});
  final Episode episode;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: CircleAvatar(child: Text('${episode.number}')),
      title: Text(episode.title),
      subtitle: Text('${episode.durationMinutes} min'),
      trailing: episode.continueProgress > 0
          ? SizedBox(
              width: 56,
              child: LinearProgressIndicator(value: episode.continueProgress),
            )
          : const Icon(Icons.play_circle_outline),
    ),
  );
}
