class Ejercicio {
  String nombre;
  int duracionMin;
  String intensidad;

  Ejercicio(this.nombre, this.duracionMin, this.intensidad);

  void mostrarInfo() {
    print('$nombre, $duracionMin minutos, Intensidad: $intensidad');
  }
}