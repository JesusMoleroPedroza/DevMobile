class Persona{
  String nombre = '';
  String apellido = '';
  int edad = 0;
  
  Persona({required String this.nombre, required String this.apellido, required int this.edad})
    : assert(edad >= 18, 'La persona debe ser mayor o igual a 18 años') {
      print('Es mayor de edad');
  }
  
  Persona.ApiData(Map<String, dynamic> datos)
    : nombre = datos['nombre'] ?? 'no registrado',
      apellido = datos['apellido'] ?? 'no registrado',
      edad = datos['edad'] ?? 0;
  
  @override
  String toString(){
    return 'Datos: \n -nombre: $nombre \n -apellido: $apellido \n -edad: $edad';
  }
}
void main() {
  final p = Persona(nombre:'jesus',apellido:'pedroza',edad:21);
  print(p);
  
  final Map<String, dynamic> perfil = {
    'nombre':'juan',
    'apellido':'molero',
    'edad': 18
  };
  
  final p2 = Persona.ApiData(perfil);
  print(p2);
}
