void main() {

}

abstract class Animal {
  String raza;
  int edad;
  
  Animal({required this.raza, required this.edad});
  
  void comer();
}

class Perro extends Animal {
  String propietario;
  
  Perro({required String raza, required int edad, required this.propietario})
    : super(raza: raza, edad: edad);
  
  void comer() {
    print("el perro de raza $raza tiene $edad años");
  }
}

class Gato implements Animal {
  String cabello;
  
  @override
  int edad;
  
  @override
  String raza;
  
  Gato({required this.cabello, required this.raza, required this.edad});
  
  @override
  void comer() {
    print("el gato tiene el cabello $cabello, es de raza $raza y tiene $edad años");
  }
}
