import 'models.dart';

/// Static mock catalog for design screens. No network or storage.
abstract final class MockData {
  static final DateTime _now = DateTime.now();

  static const List<String> channelGroups = [
    'News',
    'Sports',
    'Movies',
    'Kids',
    'Music',
  ];

  static const List<String> movieCategories = [
    'Action',
    'Drama',
    'Sci-Fi',
    'Comedy',
    'Documentary',
  ];

  static const List<String> seriesCategories = [
    'Drama',
    'Crime',
    'Sci-Fi',
    'Comedy',
    'Adventure',
  ];

  static const List<PlaylistSource> sources = [
    PlaylistSource(
      id: 'src_1',
      name: 'Home M3U',
      type: SourceType.m3u,
      url: 'https://example.com/playlist.m3u',
      isConnected: true,
    ),
    PlaylistSource(
      id: 'src_2',
      name: 'Travel Xtream',
      type: SourceType.xtream,
      server: 'https://xtream.example.com',
      username: 'demo_user',
      isConnected: false,
    ),
  ];

  static const List<String> recentSearches = [
    'News One',
    'Night Runner',
    'Harbor',
    'Channel 07',
  ];

  static final List<Channel> channels = List.generate(20, (i) {
    final n = i + 1;
    final group = channelGroups[i % channelGroups.length];
    final favorites = {1, 4, 9, 15};
    return Channel(
      id: 'ch_${n.toString().padLeft(2, '0')}',
      name: _channelName(n, group),
      group: group,
      logoSeed: 100 + n,
      isFavorite: favorites.contains(n),
      nowPlaying: _nowPlayingTitles[i % _nowPlayingTitles.length],
      progress: ((i * 17) % 90 + 5) / 100,
    );
  });

  static final List<Movie> movies = List.generate(15, (i) {
    final n = i + 1;
    return Movie(
      id: 'mv_${n.toString().padLeft(2, '0')}',
      title: _movieTitles[i],
      year: 2012 + (i % 13),
      category: movieCategories[i % movieCategories.length],
      posterSeed: 200 + n,
      durationMinutes: 95 + (i * 7) % 50,
      rating: 5.5 + (i % 9) * 0.4,
      synopsis: _synopsisFor(_movieTitles[i]),
      continueProgress: i < 4 ? (0.15 + i * 0.18).clamp(0.0, 0.85) : 0,
    );
  });

  static final List<Series> series = List.generate(5, (i) {
    final n = i + 1;
    final seasonCount = i < 2 ? 3 : 2;
    final seasons = List.generate(seasonCount, (s) => s + 1);
    final episodes = <Episode>[];
    for (final season in seasons) {
      final epCount = season == 1 ? 8 : 6;
      for (var e = 1; e <= epCount; e++) {
        episodes.add(
          Episode(
            id: 'sr_${n}_s${season}_e$e',
            season: season,
            number: e,
            title: 'Episode $e',
            durationMinutes: 42 + (e % 5),
            continueProgress: i == 0 && season == 1 && e == 3 ? 0.55 : 0,
          ),
        );
      }
    }
    return Series(
      id: 'sr_${n.toString().padLeft(2, '0')}',
      title: _seriesTitles[i],
      year: 2018 + i,
      category: seriesCategories[i],
      posterSeed: 300 + n,
      rating: 7.0 + i * 0.3,
      synopsis: _synopsisFor(_seriesTitles[i]),
      seasons: seasons,
      episodes: episodes,
      continueProgress: i < 2 ? 0.3 + i * 0.2 : 0,
    );
  });

  /// Programs covering roughly the next 6 hours for every channel.
  static final List<EpgEntry> epg = _buildEpg();

  static List<Movie> get continueWatchingMovies =>
      movies.where((m) => m.continueProgress > 0).toList();

  static List<Series> get continueWatchingSeries =>
      series.where((s) => s.continueProgress > 0).toList();

  static Channel? channelById(String id) {
    for (final c in channels) {
      if (c.id == id) return c;
    }
    return null;
  }

  static Movie? movieById(String id) {
    for (final m in movies) {
      if (m.id == id) return m;
    }
    return null;
  }

  static Series? seriesById(String id) {
    for (final s in series) {
      if (s.id == id) return s;
    }
    return null;
  }

  static List<EpgEntry> epgForChannel(String channelId) =>
      epg.where((e) => e.channelId == channelId).toList();

  static EpgEntry? currentProgram(String channelId, [DateTime? at]) {
    final instant = at ?? DateTime.now();
    for (final e in epgForChannel(channelId)) {
      if (e.contains(instant)) return e;
    }
    return null;
  }

  static EpgEntry? nextProgram(String channelId, [DateTime? at]) {
    final instant = at ?? DateTime.now();
    final upcoming = epgForChannel(channelId)
        .where((e) => e.start.isAfter(instant))
        .toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    return upcoming.isEmpty ? null : upcoming.first;
  }

  static List<SearchResultGroup> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final live = channels
        .where((c) => c.name.toLowerCase().contains(q))
        .map((c) => c.name)
        .toList();
    final film = movies
        .where((m) => m.title.toLowerCase().contains(q))
        .map((m) => m.title)
        .toList();
    final show = series
        .where((s) => s.title.toLowerCase().contains(q))
        .map((s) => s.title)
        .toList();
    return [
      if (live.isNotEmpty)
        SearchResultGroup(type: ContentType.live, title: 'Live', items: live),
      if (film.isNotEmpty)
        SearchResultGroup(
          type: ContentType.movie,
          title: 'Movies',
          items: film,
        ),
      if (show.isNotEmpty)
        SearchResultGroup(
          type: ContentType.series,
          title: 'Series',
          items: show,
        ),
    ];
  }

  static List<EpgEntry> _buildEpg() {
    final startAnchor = DateTime(
      _now.year,
      _now.month,
      _now.day,
      _now.hour,
    ).subtract(const Duration(hours: 1));
    final entries = <EpgEntry>[];
    var id = 0;
    for (final channel in channels) {
      var cursor = startAnchor;
      final endWindow = startAnchor.add(const Duration(hours: 7));
      var slot = 0;
      while (cursor.isBefore(endWindow)) {
        final minutes = 30 + (slot % 3) * 15;
        final end = cursor.add(Duration(minutes: minutes));
        entries.add(
          EpgEntry(
            id: 'epg_${++id}',
            channelId: channel.id,
            title: _epgTitles[(slot + channel.logoSeed) % _epgTitles.length],
            start: cursor,
            end: end,
          ),
        );
        cursor = end;
        slot++;
      }
    }
    return entries;
  }

  static String _channelName(int n, String group) {
    const named = {
      1: 'News One',
      2: 'News Brief',
      3: 'Sports Arena',
      4: 'Sports Night',
      5: 'Cinema Prime',
      6: 'Kids Island',
      7: 'Music Wave',
    };
    return named[n] ?? 'Channel ${n.toString().padLeft(2, '0')}';
  }

  static const List<String> _nowPlayingTitles = [
    'Evening Bulletin',
    'Match Highlights',
    'Feature Presentation',
    'Cartoon Hour',
    'Top Charts Live',
    'World Desk',
    'Late Kickoff',
    'Classic Reel',
  ];

  static const List<String> _movieTitles = [
    'Night Runner',
    'Silent Harbor',
    'Orbit Drift',
    'Copper Sky',
    'Last Lantern',
    'Glass Corridor',
    'Red Meridian',
    'Winter Circuit',
    'Open Waterline',
    'Paper Kingdom',
    'Ash Protocol',
    'Blue Atlas',
    'Iron Garden',
    'Echo Station',
    'Soft Horizon',
  ];

  static const List<String> _seriesTitles = [
    'Harbor Watch',
    'North Circuit',
    'Plain Sight',
    'Cascade Unit',
    'Far Signal',
  ];

  static const List<String> _epgTitles = [
    'Morning Brief',
    'Midday Update',
    'Local Hour',
    'Documentary Slot',
    'Live Desk',
    'Replay Block',
    'Prime Feature',
    'Late Edition',
    'Kids Block',
    'Music Mix',
    'Sports Desk',
    'World Report',
  ];

  static String _synopsisFor(String title) {
    return '$title follows ordinary people through extraordinary stakes. '
        'When a quiet decision becomes public, loyalties shift and the '
        'clock starts ticking. A calm, character-led story with room to breathe.';
  }
}
