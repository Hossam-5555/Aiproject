class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.durationMinutes,
    required this.rating,
    required this.genres,
    required this.synopsis,
    required this.progress,
    required this.isFavorite,
  });

  final String id;
  final String title;
  final int year;
  final int durationMinutes;
  final double rating;
  final List<String> genres;
  final String synopsis;
  final double progress;
  final bool isFavorite;

  Movie copyWith({
    String? id,
    String? title,
    int? year,
    int? durationMinutes,
    double? rating,
    List<String>? genres,
    String? synopsis,
    double? progress,
    bool? isFavorite,
  }) =>
      Movie(
        id: id ?? this.id,
        title: title ?? this.title,
        year: year ?? this.year,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        rating: rating ?? this.rating,
        genres: genres ?? this.genres,
        synopsis: synopsis ?? this.synopsis,
        progress: progress ?? this.progress,
        isFavorite: isFavorite ?? this.isFavorite,
      );
}
