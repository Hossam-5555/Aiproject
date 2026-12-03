import 'package:get/get.dart';

import '../../view/home/home_shell_view.dart';
import '../../view/live_tv/epg_view.dart';
import '../../view/live_tv/live_tv_view.dart';
import '../../view/movies/movie_detail_view.dart';
import '../../view/movies/movies_view.dart';
import '../../view/onboarding/onboarding_view.dart';
import '../../view/player/player_view.dart';
import '../../view/search/search_view.dart';
import '../../view/series/series_detail_view.dart';
import '../../view/series/series_view.dart';
import '../../view/settings/settings_view.dart';
import '../../view/showcase/design_showcase_view.dart';
import '../../view/sources/source_form_view.dart';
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
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeShellView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.live,
      page: () => const LiveTvView(),
      binding: LiveBinding(),
    ),
    GetPage(
      name: AppRoutes.epg,
      page: () => const EpgView(),
      binding: EpgBinding(),
    ),
    GetPage(
      name: AppRoutes.movies,
      page: () => const MoviesView(),
      binding: MoviesBinding(),
    ),
    GetPage(
      name: AppRoutes.movieDetail,
      page: () => const MovieDetailView(),
      binding: MovieDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.series,
      page: () => const SeriesView(),
      binding: SeriesBinding(),
    ),
    GetPage(
      name: AppRoutes.seriesDetail,
      page: () => const SeriesDetailView(),
      binding: SeriesDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.player,
      page: () => const PlayerView(),
      binding: PlayerBinding(),
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => const SearchView(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.sourceAdd,
      page: () => const SourceFormView(),
      binding: SourceAddBinding(),
    ),
    GetPage(
      name: AppRoutes.sourceEdit,
      page: () {
        return const SourceFormView();
      },
      binding: SourceEditBinding(),
    ),
    GetPage(
      name: AppRoutes.showcase,
      page: () => const DesignShowcaseView(),
      binding: ShowcaseBinding(),
    ),
  ];
}
