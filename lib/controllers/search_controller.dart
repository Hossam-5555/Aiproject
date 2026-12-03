import 'dart:async';

import 'package:get/get.dart';

import 'live_tv_controller.dart';
import 'movies_controller.dart';
import 'series_controller.dart';

class SearchController extends GetxController {
  final Rx<String> _query = ''.obs;
  final RxList<String> _recentSearches = <String>[].obs;
  final Rx<bool> _hasSearched = false.obs;
  Timer? _debounce;

  String get query => _query.value;
  bool get isLoading => !_hasSearched.value && _query.value.trim().isNotEmpty;
  bool get hasSearched => _hasSearched.value;
  List<String> get recentSearches => List.unmodifiable(_recentSearches);

  /// Search results are projected from the feature controllers' source lists.
  Map<String, List<String>> get results {
    final term = _query.value.trim().toLowerCase();
    if (!_hasSearched.value || term.isEmpty) {
      return const {'live': [], 'movies': [], 'series': []};
    }
    final live = Get.find<LiveTvController>().channels
        .where((item) => item.name.toLowerCase().contains(term))
        .map((item) => item.name)
        .toList(growable: false);
    final movies = Get.find<MoviesController>().movies
        .where((item) => item.title.toLowerCase().contains(term))
        .map((item) => item.title)
        .toList(growable: false);
    final series = Get.find<SeriesController>().series
        .where((item) => item.title.toLowerCase().contains(term))
        .map((item) => item.title)
        .toList(growable: false);
    return {'live': live, 'movies': movies, 'series': series};
  }

  bool get hasResults => results.values.any((items) => items.isNotEmpty);

  void onQueryChanged(String value) {
    _query.value = value;
    _hasSearched.value = false;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), _runSearch);
  }

  void addRecentSearch(String value) {
    final cleaned = value.trim();
    if (cleaned.isEmpty) return;
    _recentSearches.remove(cleaned);
    _recentSearches.insert(0, cleaned);
    if (_recentSearches.length > 8) _recentSearches.removeLast();
  }

  void _runSearch() {
    _hasSearched.value = true;
    if (hasResults) addRecentSearch(_query.value);
  }

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }
}
