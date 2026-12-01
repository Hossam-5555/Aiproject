import 'package:flutter_test/flutter_test.dart';
import 'package:wep/app/app.dart';

void main() {
  testWidgets('App boots without exception', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
