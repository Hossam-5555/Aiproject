import 'season.dart';

class Series {
  const Series({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.genres,
    required this.synopsis,
    required this.seasons,
  });

  final String id;
  final String title;
  final int year;
  final double rating;
  final List<String> genres;
  final String synopsis;
  final List<Season> seasons;

  Series copyWith({
    String? id,
    String? title,
    int? year,
    double? rating,
    List<String>? genres,
    String? synopsis,
    List<Season>? seasons,
  }) =>
      Series(
        id: id ?? this.id,
        title: title ?? this.title,
        year: year ?? this.year,
        rating: rating ?? this.rating,
        genres: genres ?? this.genres,
        synopsis: synopsis ?? this.synopsis,
        seasons: seasons ?? this.seasons,
      );
}
