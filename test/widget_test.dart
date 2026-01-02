import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exam_zeineb/main.dart';



void main() {
  testWidgets('Test de chargement du Portfolio', (WidgetTester tester) async {
    await tester.pumpWidget(const ExamZeinebApp());

    expect(find.text('Bienvenue '), findsOneWidget);

    expect(find.byIcon(Icons.person), findsWidgets);

    final ScaffoldState state = tester.firstState(find.byType(Scaffold));
    state.openDrawer();
    await tester.pumpAndSettle();
    expect(find.text('Zeineb Bouzerda'), findsOneWidget);
  });
}