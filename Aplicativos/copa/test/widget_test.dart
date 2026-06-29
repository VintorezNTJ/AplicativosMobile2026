import 'package:flutter_test/flutter_test.dart';

import 'package:copa/main.dart';

void main() {
  testWidgets('abre a tela inicial com a escalação', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GaleriaSelecaoApp());

    expect(find.text('Brasil rumo ao Hexa'), findsOneWidget);
    expect(find.text('14 nomes na escalação'), findsOneWidget);
  });
}
