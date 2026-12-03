class Episode {
  const Episode({
    required this.number,
    required this.title,
    required this.durationMinutes,
    required this.progress,
  });

  final int number;
  final String title;
  final int durationMinutes;
  final double progress;

  Episode copyWith({
    int? number,
    String? title,
    int? durationMinutes,
    double? progress,
  }) =>
      Episode(
        number: number ?? this.number,
        title: title ?? this.title,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        progress: progress ?? this.progress,
      );
}
