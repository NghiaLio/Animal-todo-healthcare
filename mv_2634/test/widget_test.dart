import 'package:flutter_test/flutter_test.dart';

import 'package:mv_2634/main.dart';

void main() {
  testWidgets('Home page renders iOS UI setup text', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MV 2634'), findsOneWidget);
    expect(find.text('UI Setup Complete'), findsOneWidget);
    expect(
      find.text('Responsive + Urbanist + iOS style theme is ready to use.'),
      findsOneWidget,
    );
  });
}
