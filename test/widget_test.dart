import 'package:flutter_test/flutter_test.dart';
import 'package:saud_tourism_flutter/main.dart';

void main() {
  testWidgets('SaudTourismApp renders web-parity RTL bottom tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const SaudTourismApp());

    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('الباقات'), findsOneWidget);
    expect(find.text('استشفاء'), findsOneWidget);
    expect(find.text('الوجهات'), findsOneWidget);
    expect(find.text('فروعنا'), findsOneWidget);
  });
}
