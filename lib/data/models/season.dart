import 'episode.dart';

class Season {
  const Season({required this.number, required this.episodes});

  final int number;
  final List<Episode> episodes;

  Season copyWith({int? number, List<Episode>? episodes}) =>
      Season(number: number ?? this.number, episodes: episodes ?? this.episodes);
}
