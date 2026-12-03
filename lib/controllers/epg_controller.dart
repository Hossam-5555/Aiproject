import 'package:get/get.dart';

import '../data/models/channel.dart';
import '../data/models/program.dart';
import 'live_tv_controller.dart';

class EpgController extends GetxController {
  final Rx<int> _selectedWindow = 0.obs;

  int get selectedWindow => _selectedWindow.value;
  List<Channel> get channels => Get.find<LiveTvController>().channels;
  DateTime get windowStart => DateTime.now().add(Duration(hours: _selectedWindow.value));
  DateTime get windowEnd => windowStart.add(const Duration(hours: 2));

  /// Builds the six-hour guide from the channels owned by LiveTvController.
  List<Program> get programs {
    final channels = Get.find<LiveTvController>().channels;
    final start = DateTime.now();
    return [
      for (final channel in channels)
        for (var slot = 0; slot < 3; slot++)
          Program(
            id: '${channel.id}_$slot',
            channelId: channel.id,
            title: switch (slot) {
              0 => channel.nowTitle,
              1 => Get.find<LiveTvController>().nextFor(channel.id),
              _ => 'Coming Up',
            },
            start: start.add(Duration(hours: slot * 2)),
            end: start.add(Duration(hours: slot * 2 + 2)),
          ),
    ];
  }

  void selectWindow(int hoursFromNow) =>
      _selectedWindow.value = hoursFromNow.clamp(0, 4);

  bool isCurrentProgram(Program program, [DateTime? instant]) {
    final now = instant ?? DateTime.now();
    return !now.isBefore(program.start) && now.isBefore(program.end);
  }

  Program? currentFor(String channelId) => programs.firstWhereOrNull(
        (program) => program.channelId == channelId && isCurrentProgram(program),
      );
}
