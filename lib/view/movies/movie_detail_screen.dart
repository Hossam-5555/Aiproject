import 'package:flutter/material.dart';

import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/live_badge.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';

/// Movie detail view with mock playback and expandable synopsis controls.
class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movie});
  final Movie movie;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  bool _expanded = false;
  bool _favorite = false;

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: ListView(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.xl),
        children: [
          AspectRatio(
            aspectRatio: 16 / 8,
            child: Container(
              color: ColorScheme.of(context).primaryContainer,
              child: Center(
                child: Icon(
                  Icons.movie_outlined,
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
                        movie.title,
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
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    LiveBadge(label: movie.category),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      '${movie.year} • ${movie.durationMinutes} min • ${movie.rating.toStringAsFixed(1)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  label: 'Play',
                  icon: Icons.play_arrow,
                  onPressed: () {},
                ),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(
                  title: 'Synopsis',
                  actionLabel: _expanded ? 'Less' : 'More',
                  onAction: () => setState(() => _expanded = !_expanded),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  movie.synopsis,
                  maxLines: _expanded ? null : 3,
                  overflow: _expanded
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                const EmptyState(
                  title: 'More like this',
                  message:
                      'Recommendations will appear in a later design step.',
                  icon: Icons.auto_awesome_outlined,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
