import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/detail_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';

class SeriesDetailView extends GetView<DetailController> {
  const SeriesDetailView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final show = controller.series;
        if (show == null) return const Scaffold(body: EmptyState(title: 'Series not found'));
        final season = controller.selectedSeasonModel;
        return Scaffold(
          appBar: AppBar(title: Text(show.title, maxLines: 1, overflow: TextOverflow.ellipsis)),
          body: ListView(padding: const EdgeInsetsDirectional.all(AppSpacing.md), children: [
            AspectRatio(aspectRatio: 16 / 9, child: DecoratedBox(decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(16)), child: Icon(Icons.video_library_outlined, size: 64, color: Theme.of(context).colorScheme.onPrimaryContainer))),
            const SizedBox(height: AppSpacing.md),
            Text(show.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text('${show.year}  •  ★ ${show.rating.toStringAsFixed(1)}', style: Theme.of(context).textTheme.bodyLarge),
            Wrap(spacing: AppSpacing.xs, children: show.genres.map((genre) => Chip(label: Text(genre))).toList()),
            FilledButton.icon(onPressed: season == null || season.episodes.isEmpty ? null : () => Get.toNamed(AppRoutes.player.replaceFirst(':id', 'ch01')), icon: const Icon(Icons.play_arrow), label: const Text('Play episode')),
            const SizedBox(height: AppSpacing.lg),
            Text('Synopsis', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(show.synopsis, maxLines: controller.synopsisExpanded ? null : 3, overflow: controller.synopsisExpanded ? TextOverflow.visible : TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyLarge),
            Align(alignment: AlignmentDirectional.centerStart, child: TextButton(onPressed: controller.toggleSynopsisExpanded, child: Text(controller.synopsisExpanded ? 'Show less' : 'Read more'))),
            if (show.seasons.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<int>(initialValue: controller.selectedSeason.clamp(0, show.seasons.length - 1), decoration: const InputDecoration(labelText: 'Season'), items: [for (var i = 0; i < show.seasons.length; i++) DropdownMenuItem(value: i, child: Text('Season ${show.seasons[i].number}'))], onChanged: (value) { if (value != null) controller.selectSeason(value); }),
              const SizedBox(height: AppSpacing.sm),
              if (season != null) for (final episode in season.episodes) Card(child: ListTile(minVerticalPadding: 12, leading: CircleAvatar(child: Text('${episode.number}')), title: Text(episode.title), subtitle: Text('${episode.durationMinutes} min'), trailing: episode.progress > 0 ? const Icon(Icons.play_circle_outline) : null, onTap: () => Get.toNamed(AppRoutes.player.replaceFirst(':id', 'ch01')))),
            ],
          ]),
        );
      });
}
