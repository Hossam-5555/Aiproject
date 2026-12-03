import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wep/core/theme/app_colors.dart';
import 'package:wep/data/models/movie.dart';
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
              child: PosterCard.fromMovie(const Movie(id: 'm01', title: 'The Quiet Harbor', year: 2024, durationMinutes: 112, rating: 8.1, genres: ['Drama'], synopsis: 'A small coastal town faces a season of change.', progress: .42, isFavorite: false)),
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
