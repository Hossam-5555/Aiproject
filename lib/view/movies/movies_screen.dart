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
import 'movie_detail_screen.dart';

/// Adaptive movie catalog with categories and continue-watching content.
class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

enum _MovieState { loading, ready, empty, error }

class _MoviesScreenState extends State<MoviesScreen> {
  String _category = 'All';
  final _state = _MovieState.ready;

  @override
  Widget build(BuildContext context) {
    final movies = _category == 'All'
        ? MockData.movies
        : MockData.movies
              .where((movie) => movie.category == _category)
              .toList();
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _categories()),
        SliverToBoxAdapter(child: _heading('Continue watching')),
        SliverToBoxAdapter(child: _continueRow()),
        SliverToBoxAdapter(child: _heading('All movies')),
        ..._catalogSlivers(context, movies),
      ],
    );
  }

  Widget _categories() => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(
      AppSpacing.md,
      AppSpacing.md,
      0,
      AppSpacing.sm,
    ),
    child: CategoryChips(
      categories: ['All', ...MockData.movieCategories],
      selected: _category,
      onSelected: (value) => setState(() => _category = value),
    ),
  );

  Widget _heading(String title) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(
      AppSpacing.md,
      AppSpacing.md,
      AppSpacing.md,
      AppSpacing.sm,
    ),
    child: SectionHeader(title: title),
  );

  Widget _continueRow() => SizedBox(
    height: 260,
    child: MockData.continueWatchingMovies.isEmpty
        ? const EmptyState(
            title: 'Nothing in progress',
            message: 'Start a movie to see it here.',
          )
        : ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.md,
            ),
            itemCount: MockData.continueWatchingMovies.length,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              final movie = MockData.continueWatchingMovies[index];
              return SizedBox(
                width: 130,
                child: PosterCard.fromMovie(
                  movie,
                  onTap: () => _openDetail(movie),
                ),
              );
            },
          ),
  );

  List<Widget> _catalogSlivers(BuildContext context, List<Movie> movies) {
    if (_state == _MovieState.loading) {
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
    if (_state == _MovieState.error) {
      return [
        const SliverFillRemaining(
          child: ErrorState(message: 'Movies could not be loaded.'),
        ),
      ];
    }
    if (_state == _MovieState.empty || movies.isEmpty) {
      return [
        const SliverFillRemaining(
          child: EmptyState(
            title: 'No movies found',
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
            delegate: SliverChildBuilderDelegate(
              (context, index) => PosterCard.fromMovie(
                movies[index],
                onTap: () => _openDetail(movies[index]),
              ),
              childCount: movies.length,
            ),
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

  void _openDetail(Movie movie) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => MovieDetailScreen(movie: movie),
    ),
  );
}
