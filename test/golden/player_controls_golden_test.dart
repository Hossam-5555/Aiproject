import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wep/core/theme/app_colors.dart';
import 'package:wep/view/player/player_screen.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('PlayerControls ${brightness.name}', (tester) async {
      await tester.binding.setSurfaceSize(const Size(560, 150));
      await tester.pumpWidget(
        MaterialApp(
          theme: _testTheme(brightness),
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: PlayerControls(
                playing: true,
                progress: .42,
                onPlayPause: () {},
                onSeek: (_) {},
                onAudio: () {},
                onSubtitles: () {},
              ),
            ),
          ),
        ),
      );
      await expectLater(
        find.byType(PlayerControls),
        matchesGoldenFile('goldens/player_controls_${brightness.name}.png'),
      );
    });
  }
}

ThemeData _testTheme(Brightness brightness) => ThemeData(
  useMaterial3: true,
  brightness: brightness,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.seed,
    brightness: brightness,
  ),
);
