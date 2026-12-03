import 'package:flutter/material.dart';

import '../../data/models/movie.dart';
import '../../data/models/series.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';

/// Displays a poster placeholder and the title for a movie or series.
class PosterCard extends StatelessWidget {
  const PosterCard({
    super.key,
    required this.title,
    this.subtitle,
    this.seed = 0,
    this.progress,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final int seed;
  final double? progress;
  final VoidCallback? onTap;

  factory PosterCard.fromMovie(Movie movie, {Key? key, VoidCallback? onTap}) =>
      PosterCard(
        key: key,
        title: movie.title,
        subtitle: '${movie.year} • ${movie.genres.join(' • ')}',
        progress: movie.progress > 0 ? movie.progress : null,
        onTap: onTap,
      );

  factory PosterCard.fromSeries(Series series, {Key? key, VoidCallback? onTap, double? progress}) => PosterCard(
        key: key,
        title: series.title,
        subtitle: '${series.year} • ${series.genres.join(' • ')}',
        progress: progress,
        onTap: onTap,
      );

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.borderMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: .72,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: AppRadius.borderMd,
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Center(
                    child: Icon(
                      Icons.movie_outlined,
                      size: 40,
                      color: scheme.onPrimaryContainer.withValues(alpha: .7),
                    ),
                  ),
                  if (progress != null)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: LinearProgressIndicator(value: progress),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}
