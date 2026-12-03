import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/player_controller.dart';
import '../../core/theme/app_spacing.dart';
import 'track_selection_sheet.dart';

class PlayerControlsOverlay extends StatelessWidget {
  const PlayerControlsOverlay({super.key, required this.controller});
  final PlayerController controller;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: Theme.of(context).colorScheme.scrim.withValues(alpha: .48),
        child: Padding(padding: const EdgeInsetsDirectional.all(AppSpacing.md), child: Column(children: [
          Row(children: [
            IconButton(onPressed: Get.back, tooltip: 'Close player', icon: const Icon(Icons.close)),
            Expanded(child: Obx(() => Text(controller.currentChannel, style: Theme.of(context).textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis))),
            IconButton(onPressed: () => _select(context, 'Audio', controller.audioTracks, controller.selectedAudio, controller.selectAudio), tooltip: 'Audio track', icon: const Icon(Icons.audiotrack)),
            IconButton(onPressed: () => _select(context, 'Subtitles', controller.subtitleTracks, controller.selectedSubtitle, controller.selectSubtitle), tooltip: 'Subtitles', icon: const Icon(Icons.subtitles_outlined)),
          ]),
          const Spacer(),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton(onPressed: controller.channelDown, tooltip: 'Previous channel', icon: const Icon(Icons.keyboard_arrow_down, size: 36)),
            IconButton(onPressed: () => controller.seek(const Duration(seconds: -10)), tooltip: 'Back 10 seconds', icon: const Icon(Icons.replay_10, size: 36)),
            Obx(() => IconButton(onPressed: controller.togglePlay, tooltip: controller.isPlaying ? 'Pause' : 'Play', icon: Icon(controller.isPlaying ? Icons.pause_circle : Icons.play_circle, size: 56))),
            IconButton(onPressed: () => controller.seek(const Duration(seconds: 10)), tooltip: 'Forward 10 seconds', icon: const Icon(Icons.forward_10, size: 36)),
            IconButton(onPressed: controller.channelUp, tooltip: 'Next channel', icon: const Icon(Icons.keyboard_arrow_up, size: 36)),
          ]),
          const Spacer(),
          Obx(() {
            final duration = controller.duration.inMilliseconds;
            final position = controller.position.inMilliseconds.clamp(0, duration);
            return Column(children: [
              Slider(value: duration == 0 ? 0 : position / duration, onChanged: (fraction) => controller.seek(Duration(milliseconds: (fraction * duration).round() - controller.position.inMilliseconds))),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(_time(controller.position), style: Theme.of(context).textTheme.bodySmall), Text(_time(controller.duration), style: Theme.of(context).textTheme.bodySmall)]),
            ]);
          }),
        ])),
      );

  void _select(BuildContext context, String title, List<String> options, String selected, ValueChanged<String> onSelected) => Get.bottomSheet<void>(TrackSelectionSheet(title: title, options: options, selected: selected, onSelected: onSelected));
  String _time(Duration value) => '${value.inMinutes.remainder(60).toString().padLeft(2, '0')}:${value.inSeconds.remainder(60).toString().padLeft(2, '0')}';
}
