import 'dart:async';
import 'dart:math';

// Clase que modela el objeto
class EstadoCorredor {
  final String personaje;
  final String item;
  final int posicion;
  final double velocidad;

  EstadoCorredor(this.personaje, this.item, this.posicion, this.velocidad);

  @override
  String toString() {
    return '🏎️  [$personaje] | Pos: $posicion° | Ítem actual: $item | Vel: ${velocidad.toStringAsFixed(1)} km/h';
  }
}

// Stream infinito
Stream<EstadoCorredor> obtenerTransmision() async* {
  final random = Random();
  final items = ['Plátano', 'Caparazón Azul', 'Champiñón', 'Superestrella', 'Rayo'];

  while (true) {
    await Future.delayed(Duration(seconds: 1)); // Emite cada segundo
    
    yield EstadoCorredor(
      'Mario',
      items[random.nextInt(items.length)],
      random.nextInt(12) + 1,
      140 + random.nextDouble() * 60,
    );
  }
}