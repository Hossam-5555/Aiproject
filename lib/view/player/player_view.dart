import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/player_controller.dart';
import '../../core/theme/app_spacing.dart';
import 'player_controls_overlay.dart';

class PlayerView extends GetView<PlayerController> {
  const PlayerView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Theme.of(context).colorScheme.scrim,
        body: SafeArea(child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: controller.showControls,
          child: Stack(fit: StackFit.expand, children: [
            Center(child: Obx(() => Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.live_tv_outlined, size: 72, color: Theme.of(context).colorScheme.onInverseSurface),
              const SizedBox(height: AppSpacing.sm),
              Text(controller.currentChannel ?? '', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.onInverseSurface)),
            ]))),
            Obx(() => controller.controlsVisible ? PlayerControlsOverlay(controller: controller) : const SizedBox.shrink()),
          ]),
        )),
      );
}
