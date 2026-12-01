import 'package:go_router/go_router.dart';

import '../view/showcase/placeholder_screen.dart';

/// Named navigation map for the IPTV design shell.
final GoRouter appRouter = GoRouter(
  initialLocation: '/showcase',
  routes: [
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const PlaceholderScreen(title: 'Onboarding'),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const PlaceholderScreen(title: 'Home'),
    ),
    GoRoute(
      path: '/live',
      name: 'live',
      builder: (context, state) => const PlaceholderScreen(title: 'Live TV'),
    ),
    GoRoute(
      path: '/movies',
      name: 'movies',
      builder: (context, state) => const PlaceholderScreen(title: 'Movies'),
    ),
    GoRoute(
      path: '/series',
      name: 'series',
      builder: (context, state) => const PlaceholderScreen(title: 'Series'),
    ),
    GoRoute(
      path: '/search',
      name: 'search',
      builder: (context, state) => const PlaceholderScreen(title: 'Search'),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const PlaceholderScreen(title: 'Settings'),
    ),
    GoRoute(
      path: '/player/:id',
      name: 'player',
      builder: (_, state) =>
          PlaceholderScreen(title: 'Player ${state.pathParameters['id']}'),
    ),
    GoRoute(
      path: '/showcase',
      name: 'showcase',
      builder: (context, state) =>
          const PlaceholderScreen(title: 'Design Showcase'),
    ),
  ],
  errorBuilder: (context, state) =>
      PlaceholderScreen(title: state.error?.toString() ?? 'Page not found'),
);
