import 'package:flutter/material.dart';

import '../../core/widgets/empty_state.dart';
import '../live_tv/live_tv_screen.dart';

/// Main navigation shell for the four primary content areas.
class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  int _index = 0;

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.live_tv_outlined),
      selectedIcon: Icon(Icons.live_tv),
      label: 'Live TV',
    ),
    NavigationDestination(
      icon: Icon(Icons.movie_outlined),
      selectedIcon: Icon(Icons.movie),
      label: 'Movies',
    ),
    NavigationDestination(
      icon: Icon(Icons.video_library_outlined),
      selectedIcon: Icon(Icons.video_library),
      label: 'Series',
    ),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
  ];

  @override
  Widget build(BuildContext context) {
    final title = ['Live TV', 'Movies', 'Series', 'Search'][_index];
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: IndexedStack(
        index: _index,
        children: const [
          LiveTvScreen(),
          _ComingSoon(title: 'Movies'),
          _ComingSoon(title: 'Series'),
          _ComingSoon(title: 'Search'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: _destinations,
      ),
    );
  }
}

class _ComingSoon extends StatelessWidget {
  const _ComingSoon({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => EmptyState(
    title: '$title is ready for the next design step',
    message: 'This area uses mock content only.',
    icon: Icons.auto_awesome_outlined,
  );
}
