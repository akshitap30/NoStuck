import 'package:flutter_test/flutter_test.dart';
import 'package:no_stuck/main.dart';

void main() {
  testWidgets('NoStuck app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NoStuckApp());
    expect(find.text('NoStuck'), findsOneWidget);
  });
}
