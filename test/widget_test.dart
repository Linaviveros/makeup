// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:makeup_advisor/injection_container.dart' as di;
import 'package:makeup_advisor/main.dart';

void main() {
  // Inicializa las dependencias que usa MakeupApp (get_it)
  setUpAll(() async {
    await di.initLocator();
  });

  testWidgets('La pantalla inicial muestra el selector', (WidgetTester tester) async {
    // Renderiza nuestra app real
    await tester.pumpWidget(const MakeupApp());

    // Verifica que aparezca el título del selector
    expect(find.text('Encuentra tu base ideal'), findsOneWidget);

    // Verifica que existan los dos dropdowns y el botón
    expect(find.byType(DropdownButtonFormField), findsNWidgets(2));
    expect(find.text('Buscar recomendaciones'), findsOneWidget);
  });
}
