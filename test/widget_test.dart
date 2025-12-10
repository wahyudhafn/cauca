import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_3/main.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const MyApp());

    // Pastikan MaterialApp muncul
    expect(find.byType(MaterialApp), findsOneWidget);

    // Pastikan halaman Dashboard muncul
    expect(find.text("Dashboard Cuaca"), findsOneWidget);
  });
}
