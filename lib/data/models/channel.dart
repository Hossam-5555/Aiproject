class Channel {
  const Channel({
    required this.id,
    required this.name,
    required this.group,
    required this.logoLabel,
    required this.nowTitle,
    required this.nowProgress,
    required this.isFavorite,
  });

  final String id;
  final String name;
  final String group;
  final String logoLabel;
  final String nowTitle;
  final double nowProgress;
  final bool isFavorite;

  Channel copyWith({
    String? id,
    String? name,
    String? group,
    String? logoLabel,
    String? nowTitle,
    double? nowProgress,
    bool? isFavorite,
  }) =>
      Channel(
        id: id ?? this.id,
        name: name ?? this.name,
        group: group ?? this.group,
        logoLabel: logoLabel ?? this.logoLabel,
        nowTitle: nowTitle ?? this.nowTitle,
        nowProgress: nowProgress ?? this.nowProgress,
        isFavorite: isFavorite ?? this.isFavorite,
      );
}
