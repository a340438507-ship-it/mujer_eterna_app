import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mujer_eterna_app/main.dart'; // Asegúrate de que este nombre coincida con tu proyecto

void main() {
  testWidgets('Verificar carga de interfaz de Eterna', (WidgetTester tester) async {
    // Aquí le decimos que intente cargar la App
    // Si en tu main.dart la clase principal se llama PantallaMujerEterna, pon ese nombre aquí:
    await tester.pumpWidget(MaterialApp(home: PantallaMujerEterna()));

    // Verifica si existe el texto del botón que creamos
    expect(find.text('Guardar en Cita Medica'), findsOneWidget);
  });
}