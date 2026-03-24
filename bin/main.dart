import 'dart:io';
import 'package:gym_tracker/gym_sistema.dart';
import 'package:gym_tracker/ejercicio.dart';

void main (){
  SistemaGym sistema = SistemaGym();
  int opcion = 0;

  while (opcion != 6) {
    print('--- Menu de sistema ---');
    print('1. Registrar Ejercicio');
    print('2. Crear Rutina');
    print('3. Agregar Ejercicio a Rutina');
    print('4. Mostrar Rutinas');
    print('5. Mostrar ejercicio');
    print('6. Salir');

    stdout.write('Seleccione una opción: ');
    opcion = int.tryParse(stdin.readLineSync()?? "") ?? 0;

    switch (opcion) {
      case 1:
        stdout.write('Nombre del ejercicio: ');
        String nombre = stdin.readLineSync()!;

        stdout.write('Duración en minutos: ');
        int duracion = int.parse(stdin.readLineSync()!);

        stdout.write('Intensidad (baja, media, alta): ');
        String intensidad = stdin.readLineSync()!;

        sistema.registarEjercicio(Ejercicio(nombre, duracion, intensidad));
        break;

      case 2:
        stdout.write('Nombre de la rutina: ');
        String nombreRutina = stdin.readLineSync()!;

        sistema.crearRutina(nombreRutina);
        break;

      case 3:
        stdout.write('Nombre de la rutina: ');
        String nombreRutina = stdin.readLineSync()!;

        stdout.write('Nombre del ejercicio: ');
        String nombreEjercicio = stdin.readLineSync()!;

        sistema.agregarEjercicioARutina(nombreRutina, nombreEjercicio);
        break;

      case 4:
        sistema.mostrarRutinas();
        break;

      case 5:
        stdout.write('Nombre del ejercicio: ');
        String nombreEjercicio = stdin.readLineSync()!;

        var e = sistema.buscarEjercicio(nombreEjercicio);

        if (e != null) {
          e.mostrarInfo();
        } else {
          print('Ejercicio no encontrado.');
        }
        break;

      case 6:
        print('Saliendo del sistema.');
        break;

      default:
        print('Opción no válida. Intente nuevamente.');
    }
  }
}

/*
Implementamos 3 clases: Ejercicio, Rutina y SistemaGym. 
La clase Ejercicio tiene atributos para el nombre, duración e 
intensidad, y un método para mostrar su información. La clase Rutina 
tiene un nombre y una lista de ejercicios, con métodos para mostrar la 
rutina y calcular su duración total. La clase SistemaGym maneja la 
lógica del sistema, permitiendo registrar ejercicios, crear rutinas, 
agregar ejercicios a rutinas y mostrar las rutinas disponibles. 
En el main, se presenta un menú interactivo para que el usuario pueda 
utilizar estas funcionalidades.
 */
