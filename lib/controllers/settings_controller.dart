import 'package:flutter/material.dart' show ThemeMode;
import 'package:get/get.dart';

import '../data/models/source.dart';

class SettingsController extends GetxController {
  final RxList<Source> _sources = <Source>[
    const Source(
      id: 'src_1',
      name: 'Home Playlist',
      type: SourceType.m3u,
      url: 'https://example.com/playlist.m3u',
      server: '',
      username: '',
      password: '',
    ),
    const Source(
      id: 'src_2',
      name: 'Travel Channels',
      type: SourceType.xtream,
      url: '',
      server: 'https://example.com',
      username: 'viewer',
      password: 'sample',
    ),
  ].obs;
  final Rx<ThemeMode> _themeMode = ThemeMode.system.obs;
  final Rx<String> _streamQuality = 'Auto'.obs;
  final Rx<bool> _autoPlayNext = true.obs;
  final Rx<bool> _wifiOnly = false.obs;

  List<Source> get sources => List.unmodifiable(_sources);
  ThemeMode get themeMode => _themeMode.value;
  String get streamQuality => _streamQuality.value;
  bool get autoPlayNext => _autoPlayNext.value;
  bool get wifiOnly => _wifiOnly.value;

  void deleteSource(String id) =>
      _sources.removeWhere((source) => source.id == id);
  void setThemeMode(ThemeMode value) => _themeMode.value = value;
  void setStreamQuality(String value) => _streamQuality.value = value;
  void setAutoPlayNext(bool value) => _autoPlayNext.value = value;
  void setWifiOnly(bool value) => _wifiOnly.value = value;
}
