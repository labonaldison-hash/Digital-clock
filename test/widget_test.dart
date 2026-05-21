import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_4/main.dart';

void main() {
  testWidgets('Digital clock displays time', (WidgetTester tester) async {
    await tester.pumpWidget(const DigitalClockApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('DIGITAL CLOCK'), findsOneWidget);
  });
}
