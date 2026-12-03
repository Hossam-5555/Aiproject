import 'package:get/get.dart';

import '../../core/mock/mock_data.dart';
import '../../view/home/home_shell_screen.dart';
import '../../view/live_tv/epg_screen.dart';
import '../../view/live_tv/live_tv_screen.dart';
import '../../view/movies/movie_detail_screen.dart';
import '../../view/movies/movies_screen.dart';
import '../../view/onboarding/onboarding_screen.dart';
import '../../view/player/player_screen.dart';
import '../../view/search/search_screen.dart';
import '../../view/series/series_detail_screen.dart';
import '../../view/series/series_screen.dart';
import '../../view/settings/settings_screen.dart';
import '../../view/showcase/design_showcase_screen.dart';
import '../../view/sources/source_form_screen.dart';
import '../bindings/epg_binding.dart';
import '../bindings/home_binding.dart';
import '../bindings/live_binding.dart';
import '../bindings/movie_detail_binding.dart';
import '../bindings/movies_binding.dart';
import '../bindings/onboarding_binding.dart';
import '../bindings/player_binding.dart';
import '../bindings/search_binding.dart';
import '../bindings/series_binding.dart';
import '../bindings/series_detail_binding.dart';
import '../bindings/settings_binding.dart';
import '../bindings/showcase_binding.dart';
import '../bindings/source_add_binding.dart';
import '../bindings/source_edit_binding.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnboardingScreen(
        onComplete: (choice) => Get.offNamed(
          choice == 'skip' ? AppRoutes.home : AppRoutes.sourceAdd,
        ),
      ),
      binding: OnboardingBinding(),
    ),
    GetPage(name: AppRoutes.home, page: () => const HomeShellScreen(), binding: HomeBinding()),
    GetPage(name: AppRoutes.live, page: () => const LiveTvScreen(), binding: LiveBinding()),
    GetPage(name: AppRoutes.epg, page: () => const EpgScreen(), binding: EpgBinding()),
    GetPage(name: AppRoutes.movies, page: () => const MoviesScreen(), binding: MoviesBinding()),
    GetPage(
      name: AppRoutes.movieDetail,
      page: () {
        final id = Get.parameters['id'];
        final movie = MockData.movies.firstWhere(
          (item) => item.id == id,
          orElse: () => MockData.movies.first,
        );
        return MovieDetailScreen(movie: movie);
      },
      binding: MovieDetailBinding(),
    ),
    GetPage(name: AppRoutes.series, page: () => const SeriesScreen(), binding: SeriesBinding()),
    GetPage(
      name: AppRoutes.seriesDetail,
      page: () {
        final id = Get.parameters['id'];
        final series = MockData.series.firstWhere(
          (item) => item.id == id,
          orElse: () => MockData.series.first,
        );
        return SeriesDetailScreen(series: series);
      },
      binding: SeriesDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.player,
      page: () => PlayerScreen(
        channel: MockData.channelById(Get.parameters['id'] ?? ''),
      ),
      binding: PlayerBinding(),
    ),
    GetPage(name: AppRoutes.search, page: () => const SearchScreen(), binding: SearchBinding()),
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen(), binding: SettingsBinding()),
    GetPage(name: AppRoutes.sourceAdd, page: () => const SourceFormScreen(), binding: SourceAddBinding()),
    GetPage(
      name: AppRoutes.sourceEdit,
      page: () {
        final id = Get.parameters['id'];
        final source = MockData.sources.firstWhere(
          (item) => item.id == id,
          orElse: () => MockData.sources.first,
        );
        return SourceFormScreen(initialSource: source);
      },
      binding: SourceEditBinding(),
    ),
    GetPage(name: AppRoutes.showcase, page: () => const DesignShowcaseScreen(), binding: ShowcaseBinding()),
  ];
}
