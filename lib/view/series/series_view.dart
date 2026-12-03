import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/series_controller.dart';
import '../../core/layout/breakpoints.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/category_chips.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/poster_card.dart';
import '../../core/widgets/section_header.dart';

class SeriesView extends GetView<SeriesController> {
  const SeriesView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final items = controller.filteredSeries;
        return CustomScrollView(slivers: [
          SliverToBoxAdapter(child: Padding(padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.md, 0, AppSpacing.sm), child: CategoryChips(categories: controller.categories, selected: controller.category, onSelected: controller.selectCategory))),
          const SliverToBoxAdapter(child: _Heading('Continue watching')),
          SliverToBoxAdapter(child: _ContinueRow(controller: controller)),
          const SliverToBoxAdapter(child: _Heading('All series')),
          if (items.isEmpty)
            const SliverFillRemaining(child: EmptyState(title: 'No series found', message: 'Try another category or add a source.'))
          else
            SliverPadding(padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.lg), sliver: SliverLayoutBuilder(builder: (context, constraints) => SliverGrid(
              delegate: SliverChildBuilderDelegate((_, index) {
                final item = items[index];
                return PosterCard.fromSeries(item, onTap: () => Get.toNamed(AppRoutes.seriesDetail.replaceFirst(':id', item.id)));
              }, childCount: items.length),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: Breakpoints.posterColumns(constraints.crossAxisExtent), crossAxisSpacing: AppSpacing.gridGap, mainAxisSpacing: AppSpacing.lg, childAspectRatio: .56),
            ))),
        ]);
      });
}

class _Heading extends StatelessWidget {
  const _Heading(this.title);
  final String title;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm), child: SectionHeader(title: title));
}

class _ContinueRow extends StatelessWidget {
  const _ContinueRow({required this.controller});
  final SeriesController controller;
  @override
  Widget build(BuildContext context) {
    final items = controller.continueWatching;
    if (items.isEmpty) return const SizedBox(height: 140, child: EmptyState(title: 'Nothing in progress', message: 'Start a series to see it here.'));
    return SizedBox(height: 260, child: ListView.separated(scrollDirection: Axis.horizontal, padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.md), itemCount: items.length, separatorBuilder: (_, index) => const SizedBox(width: AppSpacing.sm), itemBuilder: (_, index) {
      final item = items[index];
      final episode = item.seasons.expand((season) => season.episodes).firstWhere((episode) => episode.progress > 0);
      return SizedBox(width: 130, child: PosterCard.fromSeries(item, progress: episode.progress, onTap: () => Get.toNamed(AppRoutes.seriesDetail.replaceFirst(':id', item.id))));
    }));
  }
}
