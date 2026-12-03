import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/settings_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/source_card.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: Obx(() => ListView(padding: const EdgeInsetsDirectional.all(AppSpacing.md), children: [
          const SectionHeader(title: 'Sources'),
          if (controller.sources.isEmpty) const EmptyState(title: 'No sources added', message: 'Add a source to see channels and programs.'),
          for (final source in controller.sources) Padding(padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm), child: SourceCard(source: source, onTap: () => Get.toNamed(AppRoutes.sourceEdit.replaceFirst(':id', source.id)), onDelete: () => controller.deleteSource(source.id))),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton.icon(onPressed: () => Get.toNamed(AppRoutes.sourceAdd), icon: const Icon(Icons.add), label: const Text('Add source')),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Playback'),
          SwitchListTile(title: const Text('Auto-play next episode'), value: controller.autoPlayNext, onChanged: controller.setAutoPlayNext),
          SwitchListTile(title: const Text('Wi-Fi only'), value: controller.wifiOnly, onChanged: controller.setWifiOnly),
          ListTile(title: const Text('Streaming quality'), trailing: DropdownButton<String>(value: controller.streamQuality, items: const [DropdownMenuItem(value: 'Auto', child: Text('Auto')), DropdownMenuItem(value: 'High', child: Text('High')), DropdownMenuItem(value: 'Standard', child: Text('Standard'))], onChanged: (value) { if (value != null) controller.setStreamQuality(value); })),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Appearance'),
          SegmentedButton<ThemeMode>(segments: const [ButtonSegment(value: ThemeMode.system, label: Text('System')), ButtonSegment(value: ThemeMode.light, label: Text('Light')), ButtonSegment(value: ThemeMode.dark, label: Text('Dark'))], selected: {controller.themeMode}, onSelectionChanged: (value) => controller.setThemeMode(value.first)),
        ])),
      );
}
