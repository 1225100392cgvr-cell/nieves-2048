import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nieves_2048/logica/grid.dart';
import 'package:nieves_2048/logica/motor_juego.dart';
import 'package:nieves_2048/main.dart';
import 'package:nieves_2048/presentation/juego_screen.dart';

/// Juega Nieves 2048 en el emulador y toma una captura de cada momento.
/// Se corre con: flutter drive --driver=test_driver/integration_test.dart --target=integration_test/capturas_test.dart
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('partida de Nieves 2048 con capturas', (tester) async {
    Future<void> foto(String nombre) async {
      await tester.pumpAndSettle();
      await binding.takeScreenshot(nombre);
    }

    Future<void> deslizar(Offset hacia) async {
      await tester.fling(find.byKey(const Key('tablero')), hacia, 1500);
      await tester.pumpAndSettle();
    }

    // 1. Partida nueva (semilla fija para que las capturas se puedan repetir).
    await tester.pumpWidget(Nieves2048App(home: JuegoScreen(motor: MotorJuego(aleatorio: Random(7)))));
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await foto('01_partida_nueva');

    // 2. Unos movimientos en las cuatro direcciones.
    await deslizar(const Offset(-300, 0));
    await deslizar(const Offset(0, 300));
    await deslizar(const Offset(300, 0));
    await deslizar(const Offset(0, -300));
    await deslizar(const Offset(-300, 0));
    await foto('02_despues_de_deslizar');

    // 3. Tablero con todos los sabores (de Vainilla a Rompope).
    final sabores = MotorJuego(aleatorio: Random(3))
      ..grid = Grid([
        [2, 4, 8, 16],
        [256, 128, 64, 32],
        [512, 1024, null, null],
        [null, 1024, null, null],
      ]);
    await tester.pumpWidget(Nieves2048App(home: JuegoScreen(key: UniqueKey(), motor: sabores)));
    await foto('03_todos_los_sabores');

    // 4. Fusión de dos Rompopes: ¡Independencia!
    await deslizar(const Offset(0, -300));
    await foto('04_independencia_lograda');
    await tester.tap(find.text('Jugar de nuevo'));
    await tester.pumpAndSettle();

    // 5. Derrota: cuadrícula llena sin fusiones.
    final derrota = MotorJuego(aleatorio: Random(5))
      ..grid = Grid([
        [null, 2, 4, 8],
        [4, 8, 16, 32],
        [8, 16, 32, 64],
        [16, 32, 64, 128],
      ]);
    await tester.pumpWidget(Nieves2048App(home: JuegoScreen(key: UniqueKey(), motor: derrota)));
    await tester.pumpAndSettle();
    await deslizar(const Offset(-300, 0));
    await foto('05_fin_del_juego');
  });
}
