import 'package:flutter_test/flutter_test.dart';

import 'package:hogar_cr/main.dart';

void main() {
  testWidgets('HogarCR opens directly on the mobile home', (tester) async {
    await tester.pumpWidget(const HogarCRApp());

    expect(find.text('Hola 👋'), findsOneWidget);
    expect(find.text('¿Qué estás buscando hoy?'), findsOneWidget);
    expect(find.text('Comprar'), findsOneWidget);
    expect(find.text('Alquilar'), findsOneWidget);
    expect(find.text('Lotes'), findsOneWidget);
    expect(find.text('Comerciales'), findsOneWidget);
  });

  testWidgets('main navigation remains user oriented', (tester) async {
    await tester.pumpWidget(const HogarCRApp());

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Buscar'), findsOneWidget);
    expect(find.text('Publicar'), findsWidgets);
    expect(find.text('Favoritos'), findsWidgets);
    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('Panel'), findsNothing);
  });
}
