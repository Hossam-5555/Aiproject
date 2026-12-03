class Program {
  const Program({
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

  Program copyWith({
    String? id,
    String? channelId,
    String? title,
    DateTime? start,
    DateTime? end,
  }) =>
      Program(
        id: id ?? this.id,
        channelId: channelId ?? this.channelId,
        title: title ?? this.title,
        start: start ?? this.start,
        end: end ?? this.end,
      );
}
