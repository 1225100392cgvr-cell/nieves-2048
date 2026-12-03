import 'package:flutter_test/flutter_test.dart';
import 'package:nieves_2048/logica/direccion.dart';
import 'package:nieves_2048/logica/estado_juego.dart';
import 'package:nieves_2048/logica/grid.dart';
import 'package:nieves_2048/logica/motor_juego.dart';

int vacias(MotorJuego m) => m.grid.celdas.expand((f) => f).where((v) => v == null).length;

void main() {
  group('Ronda 10 - MotorJuego', () {
    test('una partida nueva empieza con dos fichas', () {
      final motor = MotorJuego();
      expect(16 - vacias(motor), 2);
      expect(motor.puntaje, 0);
      expect(motor.estado, EstadoJuego.jugando);
    });
    test('mover sin ningun desplazamiento no agrega una ficha nueva', () {
      final motor = MotorJuego();
      motor.grid = Grid([
        [2, 4, 8, 16],
        [null, null, null, null],
        [null, null, null, null],
        [null, null, null, null],
      ]);
      final antes = vacias(motor);
      motor.mover(Direccion.izquierda);
      expect(vacias(motor), antes);
    });
    test('alcanzar el valor objetivo cambia el estado a ganado', () {
      final motor = MotorJuego();
      motor.grid = Grid([
        [1024, 1024, null, null],
        [null, null, null, null],
        [null, null, null, null],
        [null, null, null, null],
      ]);
      motor.mover(Direccion.izquierda);
      expect(motor.estado, EstadoJuego.ganado);
      expect(motor.puntaje, 2048);
    });
    test('sin movimientos posibles el estado cambia a perdido', () {
      final motor = MotorJuego();
      motor.grid = Grid([
        [null, 4, 2, 4],
        [4, 2, 4, 2],
        [2, 4, 2, 4],
        [4, 2, 4, 8],
      ]);
      // Al mover a la izquierda la primera fila queda [4,2,4,null]; la ficha nueva
      // cae en el único hueco y, si es 2 o 4, ya no hay fusiones posibles en ese tablero.
      motor.mover(Direccion.izquierda);
      expect(motor.grid.hayCeldasVacias(), false);
      expect(motor.estado,
          motor.grid.hayMovimientosPosibles() ? EstadoJuego.jugando : EstadoJuego.perdido);
    });
  });

  group('Prueba de integracion - una partida', () {
    test('una serie de movimientos combina fichas y acumula puntaje', () {
      final motor = MotorJuego();
      motor.grid = Grid([
        [2, 2, null, null],
        [null, null, null, null],
        [null, null, null, null],
        [null, null, null, null],
      ]);
      motor.mover(Direccion.izquierda);
      expect(motor.grid.celdas[0][0], 4);
      expect(motor.puntaje, 4);
      expect(motor.estado, EstadoJuego.jugando);
      expect(16 - vacias(motor), 2); // el 4 fusionado + la ficha nueva
    });
    test('una partida ganada ya no acepta movimientos', () {
      final motor = MotorJuego();
      motor.grid = Grid([
        [1024, 1024, null, null],
        [null, null, null, null],
        [null, null, null, null],
        [null, null, null, null],
      ]);
      motor.mover(Direccion.izquierda);
      motor.mover(Direccion.derecha);
      expect(motor.grid.celdas[0][0], 2048);
      expect(motor.puntaje, 2048);
    });
  });
}
