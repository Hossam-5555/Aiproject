import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wep/core/theme/app_colors.dart';
import 'package:wep/data/models/channel.dart';
import 'package:wep/core/widgets/channel_tile.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('ChannelTile ${brightness.name}', (tester) async {
      await tester.binding.setSurfaceSize(const Size(420, 100));
      await tester.pumpWidget(
        MaterialApp(
          theme: _testTheme(brightness),
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(8),
              child: ChannelTile(channel: const Channel(id: 'ch01', name: 'News One', group: 'News', logoLabel: 'N1', nowTitle: 'Morning Brief', nowProgress: .42, isFavorite: false)),
            ),
          ),
        ),
      );
      await expectLater(
        find.byType(ChannelTile),
        matchesGoldenFile('goldens/channel_tile_${brightness.name}.png'),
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
