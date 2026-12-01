/// Immutable mock models for the IPTV design layer (no persistence).

enum SourceType { m3u, xtream }

enum ContentType { live, movie, series }

class PlaylistSource {
  const PlaylistSource({
    required this.id,
    required this.name,
    required this.type,
    this.url,
    this.server,
    this.username,
    this.isConnected = true,
  });

  final String id;
  final String name;
  final SourceType type;
  final String? url;
  final String? server;
  final String? username;
  final bool isConnected;
}

class Channel {
  const Channel({
    required this.id,
    required this.name,
    required this.group,
    required this.logoSeed,
    this.isFavorite = false,
    this.nowPlaying,
    this.progress = 0,
  });

  final String id;
  final String name;
  final String group;
  /// Deterministic seed for placeholder logo color / pattern.
  final int logoSeed;
  final bool isFavorite;
  final String? nowPlaying;
  /// 0.0–1.0 progress through the current program.
  final double progress;

  Channel copyWith({bool? isFavorite}) {
    return Channel(
      id: id,
      name: name,
      group: group,
      logoSeed: logoSeed,
      isFavorite: isFavorite ?? this.isFavorite,
      nowPlaying: nowPlaying,
      progress: progress,
    );
  }
}

class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.category,
    required this.posterSeed,
    required this.durationMinutes,
    required this.rating,
    required this.synopsis,
    this.continueProgress = 0,
  });

  final String id;
  final String title;
  final int year;
  final String category;
  final int posterSeed;
  final int durationMinutes;
  final double rating;
  final String synopsis;
  /// 0.0–1.0 continue-watching progress; 0 means not started.
  final double continueProgress;
}

class Episode {
  const Episode({
    required this.id,
    required this.season,
    required this.number,
    required this.title,
    required this.durationMinutes,
    this.continueProgress = 0,
  });

  final String id;
  final int season;
  final int number;
  final String title;
  final int durationMinutes;
  final double continueProgress;
}

class Series {
  const Series({
    required this.id,
    required this.title,
    required this.year,
    required this.category,
    required this.posterSeed,
    required this.rating,
    required this.synopsis,
    required this.seasons,
    required this.episodes,
    this.continueProgress = 0,
  });

  final String id;
  final String title;
  final int year;
  final String category;
  final int posterSeed;
  final double rating;
  final String synopsis;
  final List<int> seasons;
  final List<Episode> episodes;
  final double continueProgress;
}

class EpgEntry {
  const EpgEntry({
    required this.id,
    required this.channelId,
    required this.title,
    required this.start,
    required this.end,
  });

  final String id;
  final String channelId;
  final String title;
  final DateTime start;
  final DateTime end;

  bool contains(DateTime instant) =>
      !instant.isBefore(start) && instant.isBefore(end);
}

class SearchResultGroup {
  const SearchResultGroup({
    required this.type,
    required this.title,
    required this.items,
  });

  final ContentType type;
  final String title;
  final List<String> items;
}
