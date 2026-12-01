import 'package:go_router/go_router.dart';

import '../core/mock/mock_data.dart';
import '../view/home/home_shell_screen.dart';
import '../view/live_tv/epg_screen.dart';
import '../view/live_tv/live_tv_screen.dart';
import '../view/movies/movies_screen.dart';
import '../view/onboarding/onboarding_screen.dart';
import '../view/player/player_screen.dart';
import '../view/search/search_screen.dart';
import '../view/series/series_screen.dart';
import '../view/settings/settings_screen.dart';
import '../view/showcase/design_showcase_screen.dart';
import '../view/showcase/placeholder_screen.dart';
import '../view/sources/source_form_screen.dart';

/// Named navigation map for the IPTV design layer.
final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => OnboardingScreen(
        onComplete: (choice) => choice == 'skip'
            ? context.goNamed('home')
            : context.goNamed('sourceNew'),
      ),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeShellScreen(),
    ),
    GoRoute(
      path: '/live',
      name: 'live',
      builder: (context, state) => const LiveTvScreen(),
    ),
    GoRoute(
      path: '/epg',
      name: 'epg',
      builder: (context, state) => const EpgScreen(),
    ),
    GoRoute(
      path: '/movies',
      name: 'movies',
      builder: (context, state) => const MoviesScreen(),
    ),
    GoRoute(
      path: '/series',
      name: 'series',
      builder: (context, state) => const SeriesScreen(),
    ),
    GoRoute(
      path: '/search',
      name: 'search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/sources/new',
      name: 'sourceNew',
      builder: (context, state) => const SourceFormScreen(),
    ),
    GoRoute(
      path: '/sources/:id/edit',
      name: 'sourceEdit',
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final source = MockData.sources.cast().firstWhere(
          (item) => item.id == id,
          orElse: () => MockData.sources.first,
        );
        return SourceFormScreen(initialSource: source);
      },
    ),
    GoRoute(
      path: '/player/:id',
      name: 'player',
      builder: (context, state) => PlayerScreen(
        channel: MockData.channelById(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/showcase',
      name: 'showcase',
      builder: (context, state) => const DesignShowcaseScreen(),
    ),
  ],
  errorBuilder: (context, state) =>
      PlaceholderScreen(title: state.error?.toString() ?? 'Page not found'),
);
