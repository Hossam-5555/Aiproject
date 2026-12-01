import 'package:flutter/material.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/mock/mock_data.dart';
import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/category_chips.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/poster_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/skeleton_box.dart';
import 'series_detail_screen.dart';

/// Adaptive series catalog with categories and continue-watching content.
class SeriesScreen extends StatefulWidget {
  const SeriesScreen({super.key});

  @override
  State<SeriesScreen> createState() => _SeriesScreenState();
}

enum _SeriesState { loading, ready, empty, error }

class _SeriesScreenState extends State<SeriesScreen> {
  String _category = 'All';
  final _state = _SeriesState.ready;

  @override
  Widget build(BuildContext context) {
    final shows = _category == 'All'
        ? MockData.series
        : MockData.series.where((show) => show.category == _category).toList();
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              AppSpacing.md,
              0,
              AppSpacing.sm,
            ),
            child: CategoryChips(
              categories: ['All', ...MockData.seriesCategories],
              selected: _category,
              onSelected: (value) => setState(() => _category = value),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: SectionHeader(title: 'Continue watching'),
          ),
        ),
        SliverToBoxAdapter(child: _continueRow()),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: SectionHeader(title: 'All series'),
          ),
        ),
        ..._catalogSlivers(context, shows),
      ],
    );
  }

  Widget _continueRow() => SizedBox(
    height: 260,
    child: MockData.continueWatchingSeries.isEmpty
        ? const EmptyState(
            title: 'Nothing in progress',
            message: 'Start a series to see it here.',
          )
        : ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.md,
            ),
            itemCount: MockData.continueWatchingSeries.length,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              final show = MockData.continueWatchingSeries[index];
              return SizedBox(
                width: 130,
                child: PosterCard(
                  title: show.title,
                  subtitle: '${show.year} • ${show.category}',
                  seed: show.posterSeed,
                  progress: show.continueProgress,
                  onTap: () => _openDetail(show),
                ),
              );
            },
          ),
  );

  List<Widget> _catalogSlivers(BuildContext context, List<Series> shows) {
    if (_state == _SeriesState.loading) {
      return [
        SliverPadding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.md),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => const SkeletonBox(height: 220),
              childCount: 6,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.gridGap,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: .56,
            ),
          ),
        ),
      ];
    }
    if (_state == _SeriesState.error) {
      return [
        const SliverFillRemaining(
          child: ErrorState(message: 'Series could not be loaded.'),
        ),
      ];
    }
    if (_state == _SeriesState.empty || shows.isEmpty) {
      return [
        const SliverFillRemaining(
          child: EmptyState(
            title: 'No series found',
            message: 'Try another category or add a source.',
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.lg,
        ),
        sliver: SliverLayoutBuilder(
          builder: (context, constraints) => SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              final show = shows[index];
              return PosterCard(
                title: show.title,
                subtitle: '${show.year} • ${show.category}',
                seed: show.posterSeed,
                onTap: () => _openDetail(show),
              );
            }, childCount: shows.length),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: Breakpoints.posterColumns(
                constraints.crossAxisExtent,
              ),
              crossAxisSpacing: AppSpacing.gridGap,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: .56,
            ),
          ),
        ),
      ),
    ];
  }

  void _openDetail(Series show) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => SeriesDetailScreen(series: show),
    ),
  );
}
