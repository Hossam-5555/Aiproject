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
  final Rx<String?> _channelId = Rx<String?>(null);
  Timer? _hideTimer;

  bool get isPlaying => _isPlaying.value;
  bool get controlsVisible => _controlsVisible.value;
  Duration get position => _position.value;
  Duration get duration => _duration.value;
  String get selectedAudio => _selectedAudio.value;
  String get selectedSubtitle => _selectedSubtitle.value;
  String? get currentChannel {
    final selectedId = _channelId.value;
    if (!Get.isRegistered<LiveTvController>()) return null;
    final controller = Get.find<LiveTvController>();
    if (selectedId != null) {
      final selected = controller.channelById(selectedId);
      if (selected != null) return selected.name;
    }
    final channels = controller.channels;
    if (channels.isEmpty) return '';
    return channels[_channelIndex.value % channels.length].name;
  }
  List<String> get audioTracks => const ['English', 'Original'];
  List<String> get subtitleTracks => const ['Off', 'English', 'Arabic'];

  @override
  void onInit() {
    super.onInit();
    _channelId.value = Get.parameters['id'];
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
    if (!Get.isRegistered<LiveTvController>()) return;
    final controller = Get.find<LiveTvController>();
    final channels = controller.channels;
    final count = channels.length;
    if (count == 0) return;
    final currentIndex = channels.indexWhere((channel) => channel.id == _channelId.value);
    _channelIndex.value = (currentIndex < 0 ? _channelIndex.value : currentIndex + 1) % count;
    _channelId.value = channels[_channelIndex.value].id;
    showControls();
  }

  void channelDown() {
    if (!Get.isRegistered<LiveTvController>()) return;
    final controller = Get.find<LiveTvController>();
    final channels = controller.channels;
    final count = channels.length;
    if (count == 0) return;
    final currentIndex = channels.indexWhere((channel) => channel.id == _channelId.value);
    final baseIndex = currentIndex < 0 ? _channelIndex.value : currentIndex;
    _channelIndex.value = (baseIndex - 1 + count) % count;
    _channelId.value = channels[_channelIndex.value].id;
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
