import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/live_tv_controller.dart';
import '../../controllers/movies_controller.dart';
import '../../controllers/settings_controller.dart';
import '../../controllers/series_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/channel_tile.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/poster_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/skeleton_box.dart';
import '../../core/widgets/source_card.dart';

class DesignShowcaseView extends GetView<MoviesController> {
  const DesignShowcaseView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Design showcase')),
        body: ListView(padding: const EdgeInsetsDirectional.all(AppSpacing.md), children: [
          const SectionHeader(title: 'Buttons'),
          PrimaryButton(label: 'Primary action', onPressed: () {}),
          const SizedBox(height: AppSpacing.md),
          const SectionHeader(title: 'PosterCard · movie catalog state'),
          Obx(() => controller.movies.isEmpty ? const EmptyState(title: 'No movies') : PosterCard.fromMovie(controller.movies.first)),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'ChannelTile · live catalog state'),
          GetX<LiveTvController>(builder: (live) => live.channels.isEmpty ? const EmptyState(title: 'No channels') : ChannelTile(channel: live.channels.first, onFavorite: () => live.toggleFavorite(live.channels.first.id))),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'SourceCard · settings state'),
          GetX<SettingsController>(builder: (settings) => settings.sources.isEmpty ? const EmptyState(title: 'No sources') : SourceCard(source: settings.sources.first)),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Series poster · series catalog state'),
          GetX<SeriesController>(builder: (series) => series.series.isEmpty ? const EmptyState(title: 'No series') : PosterCard.fromSeries(series.series.first)),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Loading and error states'),
          const SkeletonBox(width: double.infinity, height: 72),
          const SizedBox(height: AppSpacing.sm),
          const ErrorState(message: 'Example recoverable error state'),
        ]),
      );
}
