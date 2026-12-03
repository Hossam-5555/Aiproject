import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/home_controller.dart';
import '../../core/platform/adaptive.dart';
import '../live_tv/live_tv_view.dart';
import '../movies/movies_view.dart';
import '../search/search_view.dart';
import '../series/series_view.dart';

class HomeShellView extends GetView<HomeController> {
  const HomeShellView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
    final settingsAction = AdaptiveIconButton(
      materialIcon: Icons.settings_outlined,
      cupertinoIcon: CupertinoIcons.gear,
      tooltip: 'Settings',
      onPressed: () => Get.toNamed(AppRoutes.settings),
    );
    return AdaptiveTabScaffold(
      selectedIndex: controller.selectedIndex,
      onSelected: controller.changeTab,
      tabs: [
        AdaptiveTabItem(
          label: 'Live TV',
          title: 'Live TV',
          materialIcon: Icons.live_tv_outlined,
          cupertinoIcon: CupertinoIcons.tv,
          selectedCupertinoIcon: CupertinoIcons.tv_fill,
          actions: [settingsAction],
          child: const LiveTvView(),
        ),
        AdaptiveTabItem(
          label: 'Movies',
          title: 'Movies',
          materialIcon: Icons.movie_outlined,
          cupertinoIcon: CupertinoIcons.film,
          selectedCupertinoIcon: CupertinoIcons.film_fill,
          actions: [settingsAction],
          child: MoviesView(),
        ),
        AdaptiveTabItem(
          label: 'Series',
          title: 'Series',
          materialIcon: Icons.video_library_outlined,
          cupertinoIcon: CupertinoIcons.tv_music_note,
          selectedCupertinoIcon: CupertinoIcons.tv_music_note_fill,
          actions: [settingsAction],
          child: SeriesView(),
        ),
        AdaptiveTabItem(
          label: 'Search',
          title: 'Search',
          materialIcon: Icons.search,
          cupertinoIcon: CupertinoIcons.search,
          selectedCupertinoIcon: CupertinoIcons.search,
          actions: [settingsAction],
          child: SearchView(),
        ),
      ],
    );
  });
}
