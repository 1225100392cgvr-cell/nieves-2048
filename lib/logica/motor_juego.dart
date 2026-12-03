import 'dart:math';

import 'direccion.dart';
import 'estado_juego.dart';
import 'grid.dart';

/// Orquesta la partida: puntaje, fichas nuevas y estado (jugando/ganado/perdido).
class MotorJuego {
  Grid grid = Grid.vacio();
  int puntaje = 0;
  EstadoJuego estado = EstadoJuego.jugando;
  static const int objetivoVictoria = 2048;
  final Random? _aleatorio;

  MotorJuego({Random? aleatorio}) : _aleatorio = aleatorio {
    grid.agregarFichaAleatoria(aleatorio: _aleatorio);
    grid.agregarFichaAleatoria(aleatorio: _aleatorio);
  }

  void mover(Direccion direccion) {
    if (estado != EstadoJuego.jugando) return;
    final antes = grid.celdas.map((f) => List<int?>.from(f)).toList();
    final int puntosGanados;
    switch (direccion) {
      case Direccion.izquierda:
        puntosGanados = grid.moverIzquierda();
      case Direccion.derecha:
        puntosGanados = grid.moverDerecha();
      case Direccion.arriba:
        puntosGanados = grid.moverArriba();
      case Direccion.abajo:
        puntosGanados = grid.moverAbajo();
    }
    puntaje += puntosGanados;
    if (grid.haGanado(objetivoVictoria)) {
      estado = EstadoJuego.ganado;
      return;
    }
    // Regla real del 2048: si nada se desplazó, no aparece ficha nueva.
    if (!_gridsIguales(antes, grid.celdas)) {
      grid.agregarFichaAleatoria(aleatorio: _aleatorio);
    }
    if (!grid.hayMovimientosPosibles()) {
      estado = EstadoJuego.perdido;
    }
  }

  bool _gridsIguales(List<List<int?>> a, List<List<int?>> b) {
    for (var f = 0; f < a.length; f++) {
      for (var c = 0; c < a[f].length; c++) {
        if (a[f][c] != b[f][c]) return false;
      }
    }
    return true;
  }
}
