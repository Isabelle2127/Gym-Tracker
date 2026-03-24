import 'ejercicio.dart';

class Rutina {
  String nombre;
  List<Ejercicio> ejercicios = [];

  Rutina(this.nombre);

  void agregarEjercicio(Ejercicio e) {
    ejercicios.add(e);
    print('Ejercicio agregado a la rutina.');
  }

  void mostrarRutina(){
    print ('Rutina: $nombre');
    if (ejercicios.isEmpty){
      print('No hay ejercicios en esta rutina.');
      return;
    } 
    for (var e in ejercicios) {
        e.mostrarInfo();
    }
    print ('Duracion total: ${calcularDuracionTotal()} minutos');
  }
   int calcularDuracionTotal() {
    int total = 0;
    for (var e in ejercicios) {
      total += e.duracionMin;
    }
    return total;
  }
}