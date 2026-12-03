import 'dart:async';

import 'package:get/get.dart';

import 'live_tv_controller.dart';

class PlayerController extends GetxController {
  final Rx<bool> _isPlaying = true.obs;
  final Rx<bool> _controlsVisible = true.obs;
  final Rx<Duration> _position = const Duration(minutes: 18, seconds: 30).obs;
  final Rx<Duration> _duration = const Duration(minutes: 45).obs;
  final Rx<String> _selectedAudio = 'English'.obs;
  final Rx<String> _selectedSubtitle = 'Off'.obs;
  final Rx<int> _channelIndex = 0.obs;
  Timer? _hideTimer;

  bool get isPlaying => _isPlaying.value;
  bool get controlsVisible => _controlsVisible.value;
  Duration get position => _position.value;
  Duration get duration => _duration.value;
  String get selectedAudio => _selectedAudio.value;
  String get selectedSubtitle => _selectedSubtitle.value;
  String get currentChannel {
    final channels = Get.find<LiveTvController>().channels;
    if (channels.isEmpty) return '';
    return channels[_channelIndex.value % channels.length].name;
  }
  List<String> get audioTracks => const ['English', 'Original'];
  List<String> get subtitleTracks => const ['Off', 'English', 'Arabic'];

  @override
  void onInit() {
    super.onInit();
    _scheduleHide();
  }

  void showControls() {
    _controlsVisible.value = true;
    _scheduleHide();
  }

  void togglePlay() {
    _isPlaying.value = !_isPlaying.value;
    showControls();
  }

  void seek(Duration offset) {
    final next = _position.value + offset;
    _position.value = next < Duration.zero
        ? Duration.zero
        : next > _duration.value
            ? _duration.value
            : next;
    showControls();
  }

  void channelUp() {
    final count = Get.find<LiveTvController>().channels.length;
    if (count == 0) return;
    _channelIndex.value = (_channelIndex.value + 1) % count;
    showControls();
  }

  void channelDown() {
    final count = Get.find<LiveTvController>().channels.length;
    if (count == 0) return;
    _channelIndex.value = (_channelIndex.value - 1 + count) % count;
    showControls();
  }

  void selectAudio(String value) {
    _selectedAudio.value = value;
    showControls();
  }

  void selectSubtitle(String value) {
    _selectedSubtitle.value = value;
    showControls();
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      _controlsVisible.value = false;
    });
  }

  @override
  void onClose() {
    _hideTimer?.cancel();
    super.onClose();
  }
}
