import 'package:carrera_mario_kart/carrera.dart'; 

// Future condicional
Future<void> usarItemEspecial(String item, String personaje) async {
  print('\n🌟 --- ¡EVENTO DE PODER! --- 🌟');
  print('✨ $personaje ha activado: $item ✨');
  
  // Simulación de proceso asíncrono (ej. esperar a que pase el efecto)
  await Future.delayed(Duration(seconds: 2));
  
  print('✅ El efecto de $item ha terminado.\n');
}

void main() async {
  print('🏁 ¡COMIENZA LA CARRERA! 🏁');
  print('-------------------------------------------');

  // Escuchamos el Stream infinito
  await for (var estado in obtenerTransmision()) {
    print(estado);

    // Condición: Solo usamos el Future si el ítem es poderoso
    if (estado.item == 'Superestrella' || estado.item == 'Rayo') {
      // Llamamos al Future sin 'await' para que el Stream siga fluyendo
      usarItemEspecial(estado.item, estado.personaje);
    }
  }
}