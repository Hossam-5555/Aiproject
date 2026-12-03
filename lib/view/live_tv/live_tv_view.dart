import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/live_tv_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/category_chips.dart';
import '../../core/widgets/channel_tile.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/section_header.dart';
import 'now_next_card.dart';

class LiveTvView extends GetView<LiveTvController> {
  const LiveTvView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final channels = controller.filteredChannels;
        return CustomScrollView(slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.md, 0, AppSpacing.sm),
              child: CategoryChips(categories: controller.categories, selected: controller.selectedCategory, onSelected: controller.selectCategory),
            ),
          ),
          SliverToBoxAdapter(child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SectionHeader(title: 'Now and next', actionLabel: 'Guide', onAction: () => Get.toNamed(AppRoutes.epg)),
              const SizedBox(height: AppSpacing.sm),
              NowNextCard(channel: channels.isEmpty ? null : channels.first),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(title: 'Channels'),
            ]),
          )),
          if (channels.isEmpty)
            const SliverFillRemaining(child: EmptyState(title: 'No channels found', message: 'Try another category or search.'))
          else
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
              sliver: SliverList(delegate: SliverChildBuilderDelegate((_, index) {
                final channel = channels[index];
                return Padding(padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm), child: ChannelTile(channel: channel, onFavorite: () => controller.toggleFavorite(channel.id), onTap: () => Get.toNamed(AppRoutes.player.replaceFirst(':id', channel.id))));
              }, childCount: channels.length)),
            ),
        ]);
      });
}
