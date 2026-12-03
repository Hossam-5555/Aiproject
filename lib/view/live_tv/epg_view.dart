import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/epg_controller.dart';
import '../../controllers/live_tv_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/live_badge.dart';
import '../../data/models/channel.dart';
import '../../data/models/program.dart';

class EpgView extends GetView<EpgController> {
  const EpgView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Program guide')),
        body: GetX<LiveTvController>(builder: (live) => Obx(() {
          final channels = live.channels;
          if (channels.isEmpty) return const EmptyState(title: 'No guide data', message: 'Program information will appear when a source is available.');
          return ListView.builder(
            padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.lg),
            itemCount: channels.length,
            itemBuilder: (_, index) => _GuideRow(channel: channels[index], programs: controller.programs.where((p) => p.channelId == channels[index].id).toList(), isCurrent: controller.isCurrentProgram),
          );
        })),
      );
}

class _GuideRow extends StatelessWidget {
  const _GuideRow({required this.channel, required this.programs, required this.isCurrent});
  final Channel channel;
  final List<Program> programs;
  final bool Function(Program) isCurrent;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md), child: Row(children: [
            CircleAvatar(radius: 20, child: Text(channel.logoLabel)),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(channel.name, style: Theme.of(context).textTheme.titleSmall)),
            if (programs.any(isCurrent)) const LiveBadge(),
          ])),
          const SizedBox(height: AppSpacing.xs),
          SizedBox(height: 90, child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
            itemCount: programs.length,
            separatorBuilder: (_, index) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (_, index) => _ProgramCell(program: programs[index], current: isCurrent(programs[index])),
          )),
        ]),
      );
}

class _ProgramCell extends StatelessWidget {
  const _ProgramCell({required this.program, required this.current});
  final Program program;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    return Container(
      constraints: const BoxConstraints(minWidth: 150),
      padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
      decoration: BoxDecoration(color: current ? scheme.secondaryContainer : scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12), border: current ? Border.all(color: scheme.primary) : null),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(program.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 4),
        Text('${_time(program.start)} – ${_time(program.end)}', style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }

  String _time(DateTime value) => '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';
}
