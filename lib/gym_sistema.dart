import 'ejercicio.dart';
import 'rutina.dart';

class SistemaGym {
  List<Ejercicio> listaEjercicios = [];
  List<Rutina> listaRutinas = [];

  void registarEjercicio(Ejercicio e){
    for (var ejer in listaEjercicios) {
      if (ejer.nombre.toLowerCase() == e.nombre.toLowerCase()) {
        print('Error: El ejercicio esta duplicado.');
        return;
      }
    }
     if(!(e.intensidad == 'baja' || e.intensidad == 
     'media' || e.intensidad == 'alta')) {
      print('Error: La intensidad debe ser baja, media o alta.');
      return;
     }
     listaEjercicios.add(e);
     print ('Ejercicio registrado exitosamente.');
  }

  void crearRutina (String nombre){
    for(var r in listaRutinas) {
      if (r.nombre.toLowerCase() == nombre.toLowerCase()) {
        print('Error: La rutina ya existe.');
        return;
      }
    }
    listaRutinas.add(Rutina(nombre));
    print('Rutina creada exitosamente.');
  }
  Ejercicio? buscarEjercicio(String nombre) {
    for (var e in listaEjercicios) {
      if (e.nombre.toLowerCase() == nombre.toLowerCase()) {
        return e;
      }
    }
    print('Error: Ejercicio no encontrado.');
    return null;
  }

  void agregarEjercicioARutina(String nombreRutina, String nombreEjercicio) {
    Rutina? rutina;
    Ejercicio? ejercicio;

    for (var r in listaRutinas) {
      if (r.nombre.toLowerCase() == nombreRutina.toLowerCase()) {
        rutina = r;
      }
    }
    if (rutina == null) {
      print('Error: Rutina no encontrada.');
      return;
    }
    ejercicio = buscarEjercicio(nombreEjercicio);

    if (ejercicio == null) {
      print('Error: Ejercicio no encontrado.');
      return;
    }
    rutina.agregarEjercicio(ejercicio);
  }

  void mostrarRutinas(){
    if (listaRutinas.isEmpty) {
      print('No hay rutinas registradas.');
      return;
    }
    for (var r in listaRutinas) {
      r.mostrarRutina();
    }
  }
}