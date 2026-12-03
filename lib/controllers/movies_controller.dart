import 'package:get/get.dart';

import '../data/models/movie.dart';

class MoviesController extends GetxController {
  static const List<Movie> _mockMovies = [
    Movie(id: 'm01', title: 'The Quiet Harbor', year: 2024, durationMinutes: 112, rating: 8.1, genres: ['Drama'], synopsis: 'A small coastal town faces a season of change.', progress: .42, isFavorite: false),
    Movie(id: 'm02', title: 'Northbound', year: 2023, durationMinutes: 98, rating: 7.6, genres: ['Adventure'], synopsis: 'Two friends take the long way home.', progress: .18, isFavorite: true),
    Movie(id: 'm03', title: 'Paper Skies', year: 2022, durationMinutes: 106, rating: 7.9, genres: ['Drama', 'Family'], synopsis: 'A family rebuilds its life around a shared dream.', progress: 0, isFavorite: false),
    Movie(id: 'm04', title: 'Signal at Dawn', year: 2025, durationMinutes: 121, rating: 8.4, genres: ['Thriller'], synopsis: 'A late-night radio host receives an impossible call.', progress: 0, isFavorite: false),
    Movie(id: 'm05', title: 'Garden of Echoes', year: 2021, durationMinutes: 104, rating: 7.3, genres: ['Romance'], synopsis: 'A forgotten garden brings neighbors together.', progress: .67, isFavorite: false),
    Movie(id: 'm06', title: 'The Last Map', year: 2024, durationMinutes: 116, rating: 8.0, genres: ['Adventure'], synopsis: 'A cartographer searches for a place left off every map.', progress: 0, isFavorite: true),
    Movie(id: 'm07', title: 'Blue Hour', year: 2020, durationMinutes: 92, rating: 7.1, genres: ['Drama'], synopsis: 'One evening changes a quiet neighborhood.', progress: 0, isFavorite: false),
    Movie(id: 'm08', title: 'Small Wonders', year: 2023, durationMinutes: 101, rating: 7.8, genres: ['Family', 'Comedy'], synopsis: 'A curious child finds joy in ordinary things.', progress: 0, isFavorite: false),
    Movie(id: 'm09', title: 'Hidden Valley', year: 2022, durationMinutes: 109, rating: 7.5, genres: ['Mystery'], synopsis: 'A mountain village keeps an old secret.', progress: .29, isFavorite: false),
    Movie(id: 'm10', title: 'Open Road', year: 2025, durationMinutes: 118, rating: 8.2, genres: ['Adventure'], synopsis: 'A musician sets out to find a new beginning.', progress: 0, isFavorite: false),
    Movie(id: 'm11', title: 'Second Spring', year: 2021, durationMinutes: 95, rating: 7.4, genres: ['Romance'], synopsis: 'An unexpected friendship starts after retirement.', progress: 0, isFavorite: false),
    Movie(id: 'm12', title: 'Deep Current', year: 2024, durationMinutes: 127, rating: 8.3, genres: ['Thriller'], synopsis: 'Researchers discover a signal beneath the sea.', progress: 0, isFavorite: true),
    Movie(id: 'm13', title: 'City of Lanterns', year: 2023, durationMinutes: 110, rating: 7.7, genres: ['Drama'], synopsis: 'A night-shift worker connects strangers across a city.', progress: .82, isFavorite: false),
    Movie(id: 'm14', title: 'Bright Side Up', year: 2020, durationMinutes: 89, rating: 7.0, genres: ['Comedy'], synopsis: 'A community club stages an unlikely show.', progress: 0, isFavorite: false),
    Movie(id: 'm15', title: 'Beyond the Pines', year: 2025, durationMinutes: 114, rating: 8.1, genres: ['Mystery', 'Drama'], synopsis: 'A ranger follows clues through a changing forest.', progress: 0, isFavorite: false),
  ];

  final RxList<Movie> _movies = _mockMovies.toList().obs;
  final Rx<String> _category = 'All'.obs;
  final RxSet<String> _favorites = <String>{'m02', 'm06', 'm12'}.obs;
  List<Movie> get movies => List.unmodifiable(_movies);
  String get category => _category.value;
  Set<String> get favorites => Set.unmodifiable(_favorites);
  List<String> get categories => ['All', ..._mockMovies.expand((m) => m.genres).toSet()];
  List<Movie> get filteredMovies => _movies.where((movie) =>
      _category.value == 'All' || movie.genres.contains(_category.value)).toList(growable: false);
  List<Movie> get continueWatching =>
      _movies.where((movie) => movie.progress > 0).toList(growable: false);

  void selectCategory(String value) => _category.value = value;
  void toggleFavorite(String id) {
    if (!_favorites.add(id)) _favorites.remove(id);
    final index = _movies.indexWhere((movie) => movie.id == id);
    if (index >= 0) _movies[index] = _movies[index].copyWith(isFavorite: _favorites.contains(id));
  }

  Movie? movieById(String id) => _movies.firstWhereOrNull((movie) => movie.id == id);
}
