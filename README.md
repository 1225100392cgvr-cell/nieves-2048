# 🍦 Nieves 2048 con TDD

**Actividad 3. Nieves** · Desarrollo de Aplicaciones Móviles · UTNG
Prof. Anastacio Rodríguez García · Alumno: Cristopher Gerardo Villanueva Ramírez

Clon del juego de fusión 2048 donde cada ficha es un sabor de nieve de Dolores Hidalgo: 2 es Vainilla, 4 Fresa, 8 Chocolate… 128 es **Mole** y la ficha final, 2048, es **¡Independencia!**, pintada con los colores de la bandera. Todo el algoritmo (`lib/logica/`) es Dart puro y se construyó con el ciclo **🔴 Rojo → 🟢 Verde → 🔵 Refactor**.

| Valor | Sabor | Valor | Sabor |
|---|---|---|---|
| 2 | Vainilla | 128 | Mole |
| 4 | Fresa | 256 | Tequila |
| 8 | Chocolate | 512 | Café |
| 16 | Mango | 1024 | Rompope |
| 32 | Limón | 2048 | ¡Independencia! |
| 64 | Uva | | |

## Cómo ejecutar

```bash
flutter pub get
flutter test -r expanded   # todas las pruebas
flutter run                # el juego en el emulador
```

## Estructura

```
lib/
  logica/        motor_2048 (compactar, fusionar, mover una fila) · grid (cuadrícula 4x4)
                 direccion · estado_juego · motor_juego (puntaje, fichas nuevas, victoria/derrota)
  presentation/  juego_screen (fichas con degradados y animaciones, control por deslizamiento)
  main.dart
test/            motor_2048_test · grid_test · motor_juego_test
integration_test/capturas_test.dart   partida en el emulador con capturas
```

---

## Pruebas por fase (ejecutadas en el cmd)

Cada fase se ejecutó en la terminal de Windows con `flutter test -r expanded`. En la fase **roja** la prueba se corre con el código de producción vacío (`// TODO: falta implementar`) y falla; en la **verde** se corre con el código implementado y pasa.

### Fase 1. Una fila: compactar, fusionar y mover (`test/motor_2048_test.dart`)

Rondas 1 a 3: quitar huecos, fusionar pares iguales **una sola vez** (el caso `[2,2,2,null]` → `[4,null,2,null]`) y mover una fila completa reportando si algo cambió.

**🔴 Fase roja**

![Fase 1 roja](capturas/fases/fase_01_roja.png)

**🟢 Fase verde**

![Fase 1 verde](capturas/fases/fase_01_verde.png)

### Fase 2. La cuadrícula completa (`test/grid_test.dart`)

Rondas 4 a 9: mover las 4 filas, derecha invirtiendo la fila, arriba/abajo **transponiendo** la cuadrícula, ficha nueva con `Random` inyectado, detección de movimientos posibles y de victoria.

**🔴 Fase roja**

![Fase 2 roja](capturas/fases/fase_02_roja.png)

**🟢 Fase verde**

![Fase 2 verde](capturas/fases/fase_02_verde.png)

### Fase 3. MotorJuego e integración (`test/motor_juego_test.dart`)

Ronda 10 y prueba de integración: puntaje, ficha nueva solo si el movimiento desplazó algo, estado ganado/perdido y una partida completa.

**🔴 Fase roja**

![Fase 3 roja](capturas/fases/fase_03_roja.png)

**🟢 Fase verde**

![Fase 3 verde](capturas/fases/fase_03_verde.png)

### Fase 4. Todas las pruebas juntas

![Todas las pruebas](capturas/fases/fase_04_verde.png)

---

## App corriendo en el emulador

<!-- APP_INICIO -->
Capturas tomadas en el emulador de Android con `flutter drive` (prueba de integraci&oacute;n `integration_test/capturas_test.dart`, que recorre la app y toma una foto de cada pantalla).

**La app abierta en el emulador**

<img src="capturas/app/00_emulador.png" width="380">

| | | |
|:-:|:-:|:-:|
| <img src="capturas/app/01_partida_nueva.png" width="230"><br>Partida nueva | <img src="capturas/app/02_despues_de_deslizar.png" width="230"><br>Despues de deslizar | <img src="capturas/app/03_todos_los_sabores.png" width="230"><br>Todos los sabores |
| <img src="capturas/app/04_independencia_lograda.png" width="230"><br>Independencia lograda | <img src="capturas/app/05_fin_del_juego.png" width="230"><br>Fin del juego |   |

**La prueba de integraci&oacute;n ejecutada desde el cmd**

![Prueba de integraci&oacute;n en el cmd](capturas/app/prueba_integracion_cmd.png)

<!-- APP_FIN -->

---

## Checklist del proyecto TDD

- [x] `compactarFila` y `fusionarFila` se probaron por separado antes de combinarse en `moverFilaIzquierda`
- [x] Hay una prueba específica para tres fichas iguales seguidas (no se fusionan dos veces)
- [x] `moverDerecha`, `moverArriba` y `moverAbajo` reutilizan `moverIzquierda` en vez de duplicar el algoritmo
- [x] `agregarFichaAleatoria` acepta un `Random` inyectado para pruebas deterministas
- [x] `MotorJuego` agrega ficha nueva solo si el movimiento realmente desplazó algo
- [x] La interfaz no reimplementa reglas del juego: solo traduce gestos y dibuja el estado
