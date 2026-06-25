import 'package:flutter_test/flutter_test.dart';

import 'package:caderno_de_erros/main.dart';

void main() {
  testWidgets('renders the redesigned home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Caderno de Erros'), findsOneWidget);
    expect(find.text('Nova Questão'), findsOneWidget);
    expect(find.text('Questões'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
  });
}
