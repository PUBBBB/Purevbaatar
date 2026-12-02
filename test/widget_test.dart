// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:pube/main.dart';

void main() {
  testWidgets('HOOP.MN demo entry renders', (WidgetTester tester) async {
    await tester.pumpWidget(const HoopApp());

    expect(find.text('HOOP.MN'), findsOneWidget);
    expect(find.text('ҮРГЭЛЖЛҮҮЛЭХ'), findsOneWidget);
    expect(find.text('Зочин горимоор турших'), findsOneWidget);
  });
}
