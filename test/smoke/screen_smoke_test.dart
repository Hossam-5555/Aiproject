import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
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

Widget _app(Widget child) => MaterialApp(
  theme: AppTheme.light(),
  home: Scaffold(body: child),
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  testWidgets('onboarding screen boots', (tester) async {
    await tester.pumpWidget(_app(const OnboardingView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('source form screen boots', (tester) async {
    await tester.pumpWidget(_app(const SourceFormView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('home shell screen boots', (tester) async {
    await tester.pumpWidget(_app(const HomeShellView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('live TV screen boots', (tester) async {
    await tester.pumpWidget(_app(const LiveTvView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('EPG screen boots', (tester) async {
    await tester.pumpWidget(_app(const EpgView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('movies screen boots', (tester) async {
    await tester.pumpWidget(_app(const MoviesView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('movie detail screen boots', (tester) async {
    await tester.pumpWidget(
      _app(const MovieDetailView()),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('series screen boots', (tester) async {
    await tester.pumpWidget(_app(const SeriesView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('series detail screen boots', (tester) async {
    await tester.pumpWidget(
      _app(const SeriesDetailView()),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('player screen boots', (tester) async {
    await tester.pumpWidget(
      _app(const PlayerView()),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('search screen boots', (tester) async {
    await tester.pumpWidget(_app(const SearchView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('settings screen boots', (tester) async {
    await tester.pumpWidget(_app(const SettingsView()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('showcase screen boots', (tester) async {
    await tester.pumpWidget(_app(const DesignShowcaseView()));
    expect(tester.takeException(), isNull);
  });
}
