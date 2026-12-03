import 'package:get/get.dart';

import '../data/models/episode.dart';
import '../data/models/season.dart';
import '../data/models/series.dart';

class SeriesController extends GetxController {
  static const List<Series> _mockSeries = [
    Series(id: 's01', title: 'Harbor Lights', year: 2024, rating: 8.2, genres: ['Drama'], synopsis: 'The people of a harbor town find their lives intertwined.', seasons: [Season(number: 1, episodes: [Episode(number: 1, title: 'Low Tide', durationMinutes: 42, progress: .2), Episode(number: 2, title: 'Safe Water', durationMinutes: 45, progress: 0)]), Season(number: 2, episodes: [Episode(number: 1, title: 'New Current', durationMinutes: 44, progress: 0)])]),
    Series(id: 's02', title: 'Small Detectives', year: 2023, rating: 7.9, genres: ['Mystery', 'Family'], synopsis: 'A group of curious neighbors solve everyday mysteries.', seasons: [Season(number: 1, episodes: [Episode(number: 1, title: 'The Missing Bell', durationMinutes: 26, progress: 0), Episode(number: 2, title: 'Garden Clue', durationMinutes: 27, progress: 0)])]),
    Series(id: 's03', title: 'Farther North', year: 2022, rating: 8.0, genres: ['Adventure'], synopsis: 'A field team explores remote northern landscapes.', seasons: [Season(number: 1, episodes: [Episode(number: 1, title: 'First Camp', durationMinutes: 48, progress: 0), Episode(number: 2, title: 'Ice Road', durationMinutes: 51, progress: 0)])]),
    Series(id: 's04', title: 'Open Kitchen', year: 2025, rating: 7.7, genres: ['Lifestyle'], synopsis: 'Home cooks share recipes and stories from their kitchens.', seasons: [Season(number: 1, episodes: [Episode(number: 1, title: 'Sunday Table', durationMinutes: 31, progress: 0), Episode(number: 2, title: 'Fresh Start', durationMinutes: 29, progress: 0)])]),
    Series(id: 's05', title: 'After the Rain', year: 2021, rating: 8.4, genres: ['Drama'], synopsis: 'A family begins again in a town shaped by its past.', seasons: [Season(number: 1, episodes: [Episode(number: 1, title: 'Arrival', durationMinutes: 50, progress: .55), Episode(number: 2, title: 'Letters', durationMinutes: 47, progress: 0)])]),
  ];

  final RxList<Series> _series = _mockSeries.toList().obs;
  final Rx<String> _category = 'All'.obs;
  final Rx<int> _selectedSeasonIndex = 0.obs;
  List<Series> get series => List.unmodifiable(_series);
  String get category => _category.value;
  List<String> get categories => ['All', ..._mockSeries.expand((item) => item.genres).toSet()];
  List<Series> get filteredSeries => _series.where((item) => _category.value == 'All' || item.genres.contains(_category.value)).toList(growable: false);
  List<Series> get continueWatching => _series.where((item) => item.seasons.any((season) => season.episodes.any((episode) => episode.progress > 0))).toList(growable: false);
  int get selectedSeasonIndex => _selectedSeasonIndex.value;
  Series? get selectedSeries => _series.isEmpty ? null : _series.first;
  void selectCategory(String value) => _category.value = value;
  Season? get selectedSeason {
    final item = selectedSeries;
    if (item == null || item.seasons.isEmpty) return null;
    return item.seasons[_selectedSeasonIndex.value.clamp(0, item.seasons.length - 1)];
  }
  void selectSeason(int index) {
    final item = selectedSeries;
    if (item != null && index >= 0 && index < item.seasons.length) {
      _selectedSeasonIndex.value = index;
    }
  }
  Series? seriesById(String id) => _series.firstWhereOrNull((item) => item.id == id);
}
