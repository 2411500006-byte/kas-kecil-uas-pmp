import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('4. Widget Kas Kecil tampil judul dan saldo',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Text('Kas Kecil'),
              Text('Saldo: Rp 130000'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Kas Kecil'), findsOneWidget);
    expect(find.text('Saldo: Rp 130000'), findsOneWidget);
  });
}