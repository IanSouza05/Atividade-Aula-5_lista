import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aula5_ex5/main.dart';

void main() {
  testWidgets('App carrega corretamente', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verifica se algum texto da tela aparece
    expect(find.text('Home'), findsOneWidget);
  });
}