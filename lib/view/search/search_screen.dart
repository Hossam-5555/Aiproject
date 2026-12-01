import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/mock/mock_data.dart';
import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/skeleton_box.dart';

/// Debounced mock search grouped by live channels, movies, and series.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

enum _SearchState { idle, loading, ready, empty, error }

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<SearchResultGroup> _results = const [];
  _SearchState _state = _SearchState.idle;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      setState(() {
        _state = _SearchState.idle;
        _results = const [];
      });
      return;
    }
    setState(() => _state = _SearchState.loading);
    _debounce = Timer(const Duration(milliseconds: 350), () {
      final results = MockData.search(value);
      if (!mounted) return;
      setState(() {
        _results = results;
        _state = results.isEmpty ? _SearchState.empty : _SearchState.ready;
      });
    });
  }

  void _useRecent(String query) {
    _controller.text = query;
    _controller.selection = TextSelection.collapsed(offset: query.length);
    _onQueryChanged(query);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Search')),
    body: ListView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      children: [
        TextField(
          controller: _controller,
          onChanged: _onQueryChanged,
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search your library',
          ),
        ),
        if (_state == _SearchState.idle) ...[
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Recent searches'),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final query in MockData.recentSearches)
                InputChip(
                  label: Text(query),
                  onPressed: () => _useRecent(query),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const EmptyState(
            title: 'Find something to watch',
            message: 'Search across live channels, movies, and series.',
            icon: Icons.manage_search,
          ),
        ] else if (_state == _SearchState.loading) ...[
          const SizedBox(height: AppSpacing.lg),
          const SkeletonBox(height: 72),
          const SizedBox(height: AppSpacing.sm),
          const SkeletonBox(height: 72),
        ] else if (_state == _SearchState.empty) ...[
          const SizedBox(height: AppSpacing.xl),
          const EmptyState(
            title: 'No results',
            message: 'Try a different title or search term.',
            icon: Icons.search_off,
          ),
        ] else if (_state == _SearchState.error) ...[
          const SizedBox(height: AppSpacing.xl),
          const ErrorState(message: 'Search is temporarily unavailable.'),
        ] else ...[
          for (final group in _results) _ResultGroup(group: group),
        ],
      ],
    ),
  );
}

class _ResultGroup extends StatelessWidget {
  const _ResultGroup({required this.group});
  final SearchResultGroup group;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: AppSpacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: group.title),
        const SizedBox(height: AppSpacing.xs),
        Card(
          child: Column(
            children: [
              for (var index = 0; index < group.items.length; index++)
                ListTile(
                  leading: Icon(_iconFor(group.type)),
                  title: Text(group.items[index]),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
            ],
          ),
        ),
      ],
    ),
  );

  IconData _iconFor(ContentType type) => switch (type) {
    ContentType.live => Icons.live_tv_outlined,
    ContentType.movie => Icons.movie_outlined,
    ContentType.series => Icons.video_library_outlined,
  };
}
