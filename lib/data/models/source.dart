enum SourceType { m3u, xtream }

class Source {
  const Source({
    required this.id,
    required this.name,
    required this.type,
    required this.url,
    required this.server,
    required this.username,
    required this.password,
  });

  final String id;
  final String name;
  final SourceType type;
  final String url;
  final String server;
  final String username;
  final String password;

  Source copyWith({
    String? id,
    String? name,
    SourceType? type,
    String? url,
    String? server,
    String? username,
    String? password,
  }) =>
      Source(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        url: url ?? this.url,
        server: server ?? this.server,
        username: username ?? this.username,
        password: password ?? this.password,
      );
}
