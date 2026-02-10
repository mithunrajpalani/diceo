import 'package:flutter_test/flutter_test.dart';

import 'package:diceo/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DiceoGame());

    // Verify that app starts with home screen
    expect(find.text('Diceo'), findsOneWidget);
    expect(find.text('START PARTY'), findsOneWidget);
  });
}
