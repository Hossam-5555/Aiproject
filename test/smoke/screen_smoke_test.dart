import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wep/app/bindings/epg_binding.dart';
import 'package:wep/app/bindings/home_binding.dart';
import 'package:wep/app/bindings/initial_binding.dart';
import 'package:wep/app/bindings/live_binding.dart';
import 'package:wep/app/bindings/movie_detail_binding.dart';
import 'package:wep/app/bindings/movies_binding.dart';
import 'package:wep/app/bindings/onboarding_binding.dart';
import 'package:wep/app/bindings/player_binding.dart';
import 'package:wep/app/bindings/search_binding.dart';
import 'package:wep/app/bindings/series_binding.dart';
import 'package:wep/app/bindings/series_detail_binding.dart';
import 'package:wep/app/bindings/settings_binding.dart';
import 'package:wep/app/bindings/showcase_binding.dart';
import 'package:wep/app/bindings/source_add_binding.dart';
import 'package:wep/core/theme/app_theme.dart';
import 'package:wep/view/home/home_shell_view.dart';
import 'package:wep/view/live_tv/epg_view.dart';
import 'package:wep/view/live_tv/live_tv_view.dart';
import 'package:wep/view/movies/movie_detail_view.dart';
import 'package:wep/view/movies/movies_view.dart';
import 'package:wep/view/onboarding/onboarding_view.dart';
import 'package:wep/view/player/player_view.dart';
import 'package:wep/view/search/search_view.dart';
import 'package:wep/view/series/series_detail_view.dart';
import 'package:wep/view/series/series_view.dart';
import 'package:wep/view/settings/settings_view.dart';
import 'package:wep/view/showcase/design_showcase_view.dart';
import 'package:wep/view/sources/source_form_view.dart';

Widget _app(Widget child) => GetMaterialApp(
  theme: AppTheme.light(),
  home: Scaffold(body: child),
);

void _smoke(String name, Widget view, List<Bindings> bindings) {
  group(name, () {
    setUp(() {
      Get.testMode = true;
      for (final binding in bindings) {
        binding.dependencies();
      }
    });
    tearDown(() async => Get.reset());
    testWidgets('$name boots', (tester) async {
      await tester.pumpWidget(_app(view));
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(seconds: 3));
    });
  });
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  _smoke('OnboardingView', const OnboardingView(), [OnboardingBinding()]);
  _smoke('SourceFormView', const SourceFormView(), [SourceAddBinding()]);
  _smoke('HomeShellView', const HomeShellView(), [InitialBinding(), HomeBinding()]);
  _smoke('LiveTvView', const LiveTvView(), [LiveBinding()]);
  _smoke('EpgView', const EpgView(), [InitialBinding(), EpgBinding()]);
  _smoke('MoviesView', const MoviesView(), [MoviesBinding()]);
  _smoke('MovieDetailView', const MovieDetailView(), [InitialBinding(), MovieDetailBinding()]);
  _smoke('SeriesView', const SeriesView(), [SeriesBinding()]);
  _smoke('SeriesDetailView', const SeriesDetailView(), [InitialBinding(), SeriesDetailBinding()]);
  _smoke('PlayerView', const PlayerView(), [InitialBinding(), PlayerBinding()]);
  _smoke('SearchView', const SearchView(), [InitialBinding(), SearchBinding()]);
  _smoke('SettingsView', const SettingsView(), [SettingsBinding()]);
  _smoke('DesignShowcaseView', const DesignShowcaseView(), [InitialBinding(), ShowcaseBinding()]);
}
