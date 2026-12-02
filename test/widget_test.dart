// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:latihan/main.dart';

void main() {
  testWidgets('Pengguna dapat login ke halaman home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Masuk ke Data Hewan'), findsOneWidget);

    await tester.enterText(find.bySemanticsLabel('Username (NIM)'), '12345678');
    await tester.enterText(
      find.bySemanticsLabel('Password (Program Studi)'),
      'Informatika',
    );
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Data Hewan'), findsOneWidget);
  });
}
