import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:desain_kartu_154/main.dart';

void main() {
  testWidgets('MyApp widget test', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(MyApp());

    // Verify that MyApp is rendered
    expect(find.byType(MyApp), findsOneWidget);
  });

  testWidgets('Find app bar title', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Verify app bar title exists
    expect(find.text('Kartu Profil Mahasiswa'), findsOneWidget);
  });
}
