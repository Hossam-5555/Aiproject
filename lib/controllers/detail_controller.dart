import 'package:get/get.dart';

import '../data/models/movie.dart';
import '../data/models/season.dart';
import '../data/models/series.dart';
import 'movies_controller.dart';
import 'series_controller.dart';

class DetailController extends GetxController {
  final Rx<String?> _itemId = Rx<String?>(null);
  final Rx<String?> _itemType = Rx<String?>(null);
  final Rx<bool> _isFavorite = false.obs;
  final Rx<bool> _synopsisExpanded = false.obs;
  final Rx<int> _selectedSeason = 0.obs;

  String? get itemId => _itemId.value;
  String? get itemType => _itemType.value;
  Movie? get movie {
    final id = _itemId.value;
    if (_itemType.value != 'movie' || id == null) return null;
    return Get.find<MoviesController>().movieById(id);
  }

  Series? get series {
    final id = _itemId.value;
    if (_itemType.value != 'series' || id == null) return null;
    return Get.find<SeriesController>().seriesById(id);
  }

  bool get isFavorite => _isFavorite.value;
  bool get synopsisExpanded => _synopsisExpanded.value;
  int get selectedSeason => _selectedSeason.value;
  Season? get selectedSeasonModel {
    final seasons = series?.seasons ?? const <Season>[];
    if (seasons.isEmpty) return null;
    return seasons[_selectedSeason.value.clamp(0, seasons.length - 1)];
  }

  @override
  void onInit() {
    super.onInit();
    _itemId.value = Get.parameters['id'];
    final route = Get.currentRoute;
    _itemType.value = route.startsWith('/movie/')
        ? 'movie'
        : route.startsWith('/series/')
            ? 'series'
            : null;
    _isFavorite.value = movie?.isFavorite ?? false;
  }

  void toggleFavorite() => _isFavorite.value = !_isFavorite.value;
  void toggleSynopsisExpanded() => _synopsisExpanded.value = !_synopsisExpanded.value;
  void selectSeason(int index) {
    final seasons = series?.seasons ?? const <Season>[];
    if (index >= 0 && index < seasons.length) _selectedSeason.value = index;
  }
}
