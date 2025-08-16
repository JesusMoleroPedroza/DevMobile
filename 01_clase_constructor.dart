class Persona{
  String nombre = '';
  String apellido = '';
  int edad = 0;
  String telefono = '';
  String email = '';
  
 
  Persona(String nombre,String apellido, int edad, String telefono, String email){
    this.nombre = nombre;
    this.apellido = apellido;
    this.edad = edad;
    this.telefono = telefono;
    this.email = email;
  }
  
  String toString(){
    return 'datos: \n nombre: ${nombre} ${apellido} \n edad: ${edad} \n telefono: ${telefono} \n correo: ${email}';
  }
}

class Animal{
  String raza = '';
  String propietario = '';
  String fecha_nacimiento = '';
  bool vacunas = false;
  
  Animal({required this.raza,required this.propietario,required this.fecha_nacimiento,required this.vacunas});
  
  String toString(){
    return 'datos 2: \n Animal Raza: ${raza} \n propietario: ${propietario} \n fecha nacimiento : ${fecha_nacimiento} \n vacunas: ${vacunas}.';
  }
}

void main() {
  Persona p = new Persona('jesus','molero', 21, '3001231230', 'jesus@gmail.com');
  print(p);
  
  Animal a = new Animal(raza:'pitbul', propietario:'jesus', fecha_nacimiento:'4/3/2021', vacunas:true);
  print(a);
}
