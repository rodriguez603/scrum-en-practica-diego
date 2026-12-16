import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:global/main.dart';

void main() {
  testWidgets('Diego puede abrir y cerrar el mensaje en una pantalla móvil', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ScrumApp());
    await tester.pumpAndSettle();

    expect(find.text('Scrum\nen práctica', findRichText: true), findsOneWidget);
    expect(find.text('Diego'), findsOneWidget);
    expect(
      tester.widget<Image>(find.byType(Image)).image,
      const AssetImage('assets/tablero-sprint.jpg'),
    );
    expect(find.byType(AlertDialog), findsNothing);

    await tester.tap(find.text('Ver mensaje'));
    await tester.pumpAndSettle();
    expect(find.text('¡Sprint completado, Diego!'), findsOneWidget);

    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);

    await tester.ensureVisible(find.text('Retrospectiva'));
    await tester.pumpAndSettle();
    expect(find.text('Retrospectiva').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
