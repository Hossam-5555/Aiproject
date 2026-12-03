import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/search_controller.dart' as search;
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/section_header.dart';

class SearchView extends GetView<search.SearchController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final results = controller.results;
        return ListView(padding: const EdgeInsetsDirectional.all(AppSpacing.md), children: [
          TextField(keyboardType: TextInputType.text, textInputAction: TextInputAction.search, onChanged: controller.onQueryChanged, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search channels, movies, and series')),
          const SizedBox(height: AppSpacing.lg),
          if (controller.query.isEmpty) ...[
            const SectionHeader(title: 'Recent searches'),
            if (controller.recentSearches.isEmpty) const EmptyState(title: 'No recent searches', message: 'Search results will appear here.'),
            for (final term in controller.recentSearches) ListTile(minVerticalPadding: 12, leading: const Icon(Icons.history), title: Text(term), onTap: () => controller.onQueryChanged(term)),
          ] else if (controller.isLoading)
            const Center(child: Padding(padding: EdgeInsetsDirectional.all(AppSpacing.lg), child: CircularProgressIndicator()))
          else if (!controller.hasResults)
            const EmptyState(title: 'No results found', message: 'Try a different search term.')
          else
            for (final entry in results.entries.where((entry) => entry.value.isNotEmpty)) ...[
              SectionHeader(title: _label(entry.key)),
              for (final value in entry.value) ListTile(minVerticalPadding: 12, leading: Icon(_icon(entry.key)), title: Text(value), onTap: () => controller.addRecentSearch(value)),
            ],
        ]);
      });

  String _label(String key) => switch (key) { 'live' => 'Live TV', 'movies' => 'Movies', _ => 'Series' };
  IconData _icon(String key) => switch (key) { 'live' => Icons.live_tv_outlined, 'movies' => Icons.movie_outlined, _ => Icons.video_library_outlined };
}
