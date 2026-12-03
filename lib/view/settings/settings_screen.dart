import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../core/mock/mock_data.dart';
import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/skeleton_box.dart';
import '../../core/widgets/source_card.dart';

/// Settings surface for mock sources, playback, appearance, and app details.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

enum _SourceListState { loading, ready, empty, error }

class _SettingsScreenState extends State<SettingsScreen> {
  late List<PlaylistSource> _sources;
  ThemeMode _themeMode = ThemeMode.system;
  final _sourceState = _SourceListState.ready;
  bool _autoplay = true;
  bool _wifiOnly = false;

  @override
  void initState() {
    super.initState();
    _sources = [...MockData.sources];
  }

  void _deleteSource(PlaylistSource source) =>
      setState(() => _sources.removeWhere((item) => item.id == source.id));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Settings')),
    body: ListView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      children: [
        const SectionHeader(title: 'Sources'),
        const SizedBox(height: AppSpacing.sm),
        _buildSources(),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Playback'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Autoplay next episode'),
                value: _autoplay,
                onChanged: (value) => setState(() => _autoplay = value),
              ),
              SwitchListTile(
                title: const Text('Wi-Fi only'),
                subtitle: const Text('Mock preference for mobile data'),
                value: _wifiOnly,
                onChanged: (value) => setState(() => _wifiOnly = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Appearance'),
        Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
            child: SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('System')),
                ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ],
              selected: {_themeMode},
              onSelectionChanged: (value) =>
                  setState(() => _themeMode = value.first),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'About'),
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('IPTV Player'),
            subtitle: Text('Design layer • Mock content only'),
          ),
        ),
      ],
    ),
  );

  Widget _buildSources() {
    if (_sourceState == _SourceListState.loading) {
      return const Column(
        children: [
          SkeletonBox(height: 72),
          SizedBox(height: AppSpacing.sm),
          SkeletonBox(height: 72),
        ],
      );
    }
    if (_sourceState == _SourceListState.error) {
      return const ErrorState(message: 'Sources could not be loaded.');
    }
    if (_sourceState == _SourceListState.empty || _sources.isEmpty) {
      return EmptyState(
        title: 'No sources yet',
        message: 'Add your own M3U or Xtream source to get started.',
        action: OutlinedButton.icon(
          onPressed: () => _openForm(),
          icon: const Icon(Icons.add),
          label: const Text('Add source'),
        ),
      );
    }
    return Column(
      children: [
        for (final source in _sources)
          Dismissible(
            key: ValueKey(source.id),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _deleteSource(source),
            background: Container(
              alignment: AlignmentDirectional.centerEnd,
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.lg),
              color: Theme.of(context).colorScheme.errorContainer,
              child: Icon(
                Icons.delete_outline,
                color: Theme.of(context).colorScheme.onErrorContainer,
              ),
            ),
            child: SourceCard(source: source, onTap: () => _openForm(source)),
          ),
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            onPressed: () => _openForm(),
            icon: const Icon(Icons.add),
            label: const Text('Add source'),
          ),
        ),
      ],
    );
  }

  void _openForm([PlaylistSource? source]) {
    if (source == null) {
      Get.toNamed(AppRoutes.sourceAdd);
    } else {
      Get.toNamed(AppRoutes.sourceEdit.replaceFirst(':id', source.id));
    }
  }
}
