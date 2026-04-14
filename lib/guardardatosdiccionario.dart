import 'clasedoctor.dart';
import 'diccionariodoctor.dart';

class GuardarDatosDiccionario {
  // Id autonumérico
  static int _currentId = 1;

  static void guardarDoctor(String nombre, String especialidad, double salario) {
    int id = _currentId++;
    Doctor nuevoDoctor = Doctor(
      id: id,
      nombre: nombre,
      especialidad: especialidad,
      salario: salario,
    );
    // Conforme se vayan registrando se guarden en el diccionario
    datosempleado[id] = nuevoDoctor;
  }
}
