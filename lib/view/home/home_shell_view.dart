import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/home_controller.dart';
import '../live_tv/live_tv_view.dart';
import '../movies/movies_view.dart';
import '../search/search_view.dart';
import '../series/series_view.dart';

class HomeShellView extends GetView<HomeController> {
  const HomeShellView({super.key});

  static const _titles = ['Live TV', 'Movies', 'Series', 'Search'];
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
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Obx(() => Text(_titles[controller.selectedIndex])),
      actions: [
        IconButton(
          onPressed: () => Get.toNamed(AppRoutes.settings),
          icon: const Icon(Icons.settings_outlined),
          tooltip: 'Settings',
        ),
      ],
    ),
    body: Obx(
      () => IndexedStack(
        index: controller.selectedIndex,
        children: const [
          LiveTvView(),
          MoviesView(),
          SeriesView(),
          SearchView(),
        ],
      ),
    ),
    bottomNavigationBar: Obx(
      () => NavigationBar(
        selectedIndex: controller.selectedIndex,
        onDestinationSelected: controller.changeTab,
        destinations: _destinations,
      ),
    ),
  );
}
