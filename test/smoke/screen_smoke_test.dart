import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wep/core/mock/mock_data.dart';
import 'package:wep/core/theme/app_theme.dart';
import 'package:wep/view/home/home_shell_screen.dart';
import 'package:wep/view/live_tv/epg_screen.dart';
import 'package:wep/view/live_tv/live_tv_screen.dart';
import 'package:wep/view/movies/movie_detail_screen.dart';
import 'package:wep/view/movies/movies_screen.dart';
import 'package:wep/view/onboarding/onboarding_screen.dart';
import 'package:wep/view/player/player_screen.dart';
import 'package:wep/view/search/search_screen.dart';
import 'package:wep/view/series/series_detail_screen.dart';
import 'package:wep/view/series/series_screen.dart';
import 'package:wep/view/settings/settings_screen.dart';
import 'package:wep/view/showcase/design_showcase_screen.dart';
import 'package:wep/view/sources/source_form_screen.dart';

Widget _app(Widget child) => MaterialApp(
  theme: AppTheme.light(),
  home: Scaffold(body: child),
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  testWidgets('onboarding screen boots', (tester) async {
    await tester.pumpWidget(_app(const OnboardingScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('source form screen boots', (tester) async {
    await tester.pumpWidget(_app(const SourceFormScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('home shell screen boots', (tester) async {
    await tester.pumpWidget(_app(const HomeShellScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('live TV screen boots', (tester) async {
    await tester.pumpWidget(_app(const LiveTvScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('EPG screen boots', (tester) async {
    await tester.pumpWidget(_app(const EpgScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('movies screen boots', (tester) async {
    await tester.pumpWidget(_app(const MoviesScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('movie detail screen boots', (tester) async {
    await tester.pumpWidget(
      _app(MovieDetailScreen(movie: MockData.movies.first)),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('series screen boots', (tester) async {
    await tester.pumpWidget(_app(const SeriesScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('series detail screen boots', (tester) async {
    await tester.pumpWidget(
      _app(SeriesDetailScreen(series: MockData.series.first)),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('player screen boots', (tester) async {
    await tester.pumpWidget(
      _app(PlayerScreen(channel: MockData.channels.first)),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('search screen boots', (tester) async {
    await tester.pumpWidget(_app(const SearchScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('settings screen boots', (tester) async {
    await tester.pumpWidget(_app(const SettingsScreen()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('showcase screen boots', (tester) async {
    await tester.pumpWidget(_app(const DesignShowcaseScreen()));
    expect(tester.takeException(), isNull);
  });
}
