import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/detail_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';

class MovieDetailView extends GetView<DetailController> {
  const MovieDetailView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final movie = controller.movie;
        if (movie == null) return const Scaffold(body: EmptyState(title: 'Movie not found'));
        return Scaffold(
          appBar: AppBar(title: Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis), actions: [IconButton(tooltip: 'Favorite', onPressed: controller.toggleFavorite, icon: Icon(controller.isFavorite ? Icons.favorite : Icons.favorite_border))]),
          body: ListView(padding: const EdgeInsetsDirectional.all(AppSpacing.md), children: [
            AspectRatio(aspectRatio: 16 / 9, child: DecoratedBox(decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(16)), child: Icon(Icons.movie_outlined, size: 64, color: Theme.of(context).colorScheme.onPrimaryContainer))),
            const SizedBox(height: AppSpacing.md),
            Text(movie.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text('${movie.year}  •  ${movie.durationMinutes} min  •  ★ ${movie.rating.toStringAsFixed(1)}', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: AppSpacing.sm),
            Wrap(spacing: AppSpacing.xs, children: movie.genres.map((genre) => Chip(label: Text(genre))).toList()),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.play_arrow), label: const Text('Play')),
            const SizedBox(height: AppSpacing.lg),
            Text('Synopsis', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(movie.synopsis, maxLines: controller.synopsisExpanded ? null : 3, overflow: controller.synopsisExpanded ? TextOverflow.visible : TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyLarge),
            Align(alignment: AlignmentDirectional.centerStart, child: TextButton(onPressed: controller.toggleSynopsisExpanded, child: Text(controller.synopsisExpanded ? 'Show less' : 'Read more'))),
          ]),
        );
      });
}
