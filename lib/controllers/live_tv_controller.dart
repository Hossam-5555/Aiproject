import 'package:get/get.dart';

import '../data/models/channel.dart';

class LiveTvController extends GetxController {
  static const List<Channel> _mockChannels = [
    Channel(id: 'ch01', name: 'News One', group: 'News', logoLabel: 'N1', nowTitle: 'Morning Brief', nowProgress: .42, isFavorite: false),
    Channel(id: 'ch02', name: 'World Report', group: 'News', logoLabel: 'WR', nowTitle: 'World Today', nowProgress: .68, isFavorite: true),
    Channel(id: 'ch03', name: 'City News', group: 'News', logoLabel: 'CN', nowTitle: 'City Desk', nowProgress: .24, isFavorite: false),
    Channel(id: 'ch04', name: 'Cinema One', group: 'Movies', logoLabel: 'C1', nowTitle: 'The Long Road', nowProgress: .55, isFavorite: false),
    Channel(id: 'ch05', name: 'Cinema Two', group: 'Movies', logoLabel: 'C2', nowTitle: 'Hidden Valley', nowProgress: .13, isFavorite: true),
    Channel(id: 'ch06', name: 'Action Plus', group: 'Movies', logoLabel: 'AP', nowTitle: 'Final Mission', nowProgress: .76, isFavorite: false),
    Channel(id: 'ch07', name: 'Sport One', group: 'Sports', logoLabel: 'S1', nowTitle: 'Live Match', nowProgress: .36, isFavorite: false),
    Channel(id: 'ch08', name: 'Sport Arena', group: 'Sports', logoLabel: 'SA', nowTitle: 'Game Review', nowProgress: .82, isFavorite: true),
    Channel(id: 'ch09', name: 'Sport World', group: 'Sports', logoLabel: 'SW', nowTitle: 'Track Finals', nowProgress: .19, isFavorite: false),
    Channel(id: 'ch10', name: 'Family Time', group: 'Family', logoLabel: 'FT', nowTitle: 'Bright Days', nowProgress: .61, isFavorite: false),
    Channel(id: 'ch11', name: 'Kids Club', group: 'Family', logoLabel: 'KC', nowTitle: 'Little Explorers', nowProgress: .31, isFavorite: false),
    Channel(id: 'ch12', name: 'Science One', group: 'Documentary', logoLabel: 'S1', nowTitle: 'Ocean Life', nowProgress: .48, isFavorite: true),
    Channel(id: 'ch13', name: 'Nature View', group: 'Documentary', logoLabel: 'NV', nowTitle: 'Wild Places', nowProgress: .91, isFavorite: false),
    Channel(id: 'ch14', name: 'History Room', group: 'Documentary', logoLabel: 'HR', nowTitle: 'Ancient Cities', nowProgress: .27, isFavorite: false),
    Channel(id: 'ch15', name: 'Music Mix', group: 'Music', logoLabel: 'MM', nowTitle: 'Acoustic Hour', nowProgress: .57, isFavorite: false),
    Channel(id: 'ch16', name: 'Sound Stage', group: 'Music', logoLabel: 'SS', nowTitle: 'Studio Live', nowProgress: .08, isFavorite: false),
    Channel(id: 'ch17', name: 'Culture', group: 'Lifestyle', logoLabel: 'CU', nowTitle: 'Design Notes', nowProgress: .73, isFavorite: false),
    Channel(id: 'ch18', name: 'Travel Desk', group: 'Lifestyle', logoLabel: 'TD', nowTitle: 'Coastal Routes', nowProgress: .38, isFavorite: true),
    Channel(id: 'ch19', name: 'Food Table', group: 'Lifestyle', logoLabel: 'FT', nowTitle: 'Simple Suppers', nowProgress: .64, isFavorite: false),
    Channel(id: 'ch20', name: 'Learning', group: 'Education', logoLabel: 'LE', nowTitle: 'Space Explained', nowProgress: .16, isFavorite: false),
  ];

  final RxList<Channel> _channels = _mockChannels.toList().obs;
  final Rx<String> _selectedCategory = 'All'.obs;
  final Rx<String> _searchQuery = ''.obs;
  final RxSet<String> _favorites = <String>{'ch02', 'ch05', 'ch08', 'ch12', 'ch18'}.obs;

  List<Channel> get channels => List.unmodifiable(_channels);
  List<String> get categories => ['All', ..._mockChannels.map((c) => c.group).toSet()];
  String get selectedCategory => _selectedCategory.value;
  String get searchQuery => _searchQuery.value;
  Set<String> get favorites => Set.unmodifiable(_favorites);

  List<Channel> get filteredChannels {
    final query = _searchQuery.value.trim().toLowerCase();
    return _channels.where((channel) {
      final categoryMatches = _selectedCategory.value == 'All' ||
          channel.group == _selectedCategory.value;
      final queryMatches = query.isEmpty ||
          channel.name.toLowerCase().contains(query) ||
          channel.nowTitle.toLowerCase().contains(query);
      return categoryMatches && queryMatches;
    }).toList(growable: false);
  }

  void selectCategory(String value) => _selectedCategory.value = value;
  void setSearchQuery(String value) => _searchQuery.value = value;

  void toggleFavorite(String id) {
    if (!_favorites.add(id)) _favorites.remove(id);
    final index = _channels.indexWhere((channel) => channel.id == id);
    if (index >= 0) {
      _channels[index] = _channels[index].copyWith(isFavorite: _favorites.contains(id));
    }
  }

  Channel? channelById(String id) => _channels.firstWhereOrNull((c) => c.id == id);
  String nowFor(String id) => channelById(id)?.nowTitle ?? '';
  String nextFor(String id) => 'Coming Up';
}
