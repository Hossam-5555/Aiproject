import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wep/core/theme/app_colors.dart';
import 'package:wep/core/mock/mock_data.dart';
import 'package:wep/core/widgets/poster_card.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('PosterCard ${brightness.name}', (tester) async {
      await tester.binding.setSurfaceSize(const Size(180, 330));
      await tester.pumpWidget(
        MaterialApp(
          theme: _testTheme(brightness),
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: PosterCard.fromMovie(MockData.movies.first),
            ),
          ),
        ),
      );
      await expectLater(
        find.byType(PosterCard),
        matchesGoldenFile('goldens/poster_card_${brightness.name}.png'),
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
