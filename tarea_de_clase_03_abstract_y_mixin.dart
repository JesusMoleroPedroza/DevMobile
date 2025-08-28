abstract class Biometal{
  String modelo;
  String elemento;
  
  Biometal({required this.modelo, required this.elemento});
  
  void estadisticas();
}

abstract class UsuarioHumano extends Biometal {
  String nombre;
  int salud;
  int defensa;
  int dmg;
  
  UsuarioHumano({required String modelo, required String elemento, required this.nombre, required this.salud, required this.defensa, required this.dmg})
    : super(modelo: modelo, elemento: elemento);
  
  void estadisticas() {
    print("el usuario humano $nombre posee un Biometal modelo $modelo con el elemento $elemento \n estadisticas: \n- HP: $salud \n- DEF: $defensa \n- DMG: $dmg ");
  }

}

abstract class UsuarioAnimal extends Biometal {
  String animal;
  int salud;
  int defensa;
  int dmg;
  
  UsuarioAnimal({required String modelo, required String elemento, required this.animal, required this.salud, required this.defensa, required this.dmg})
    : super(modelo: modelo, elemento: elemento);
  
  void estadisticas() {
    print("el usuario animal $animal posee un Biometal modelo $modelo con el elemento $elemento \n estadisticas: \n- HP: $salud \n- DEF: $defensa \n- DMG: $dmg ");
  }

}



mixin dmg_distancia {
  void ataqueM() => print("los ataques aplican daño mágico");
}

mixin dmg_cerca {
  void ataqueF() => print("los ataques solo dañan físicamente");
}



class CampoPeleaAliada extends UsuarioHumano with dmg_distancia, dmg_cerca {
  String rol;
  
  CampoPeleaAliada({required String modelo, required String elemento, required String nombre, required int salud, required int defensa, required int dmg, required this.rol})
    : super(nombre: nombre,salud: salud,defensa: defensa, dmg: dmg, elemento: elemento, modelo: modelo);
  void camino(){
    print("el jugador es $rol");
  }
}

class CampoPeleaEnemiga extends UsuarioAnimal with dmg_distancia, dmg_cerca {
  String rol;
  
  CampoPeleaEnemiga({required String modelo, required String elemento, required String animal, required int salud, required int defensa, required int dmg, required this.rol})
    : super(animal: animal,salud: salud,defensa: defensa, dmg: dmg, elemento: elemento, modelo: modelo);
  
  void camino(){
    print("el jugador es $rol");
  }
}

void main() {
  final jugador = CampoPeleaAliada(nombre: "jesus",rol: "tirador",elemento: "fuego", dmg: 200,salud: 600, defensa: 50, modelo: "FX");
  jugador.camino();
  jugador.estadisticas();
  jugador.ataqueM();
  
  final jugador2 = CampoPeleaEnemiga(animal: "oso",rol: "luchador",elemento: "electrico", dmg: 400,salud: 1000, defensa: 90, modelo: "HX");
  jugador2.camino();
  jugador2.estadisticas();
  jugador2.ataqueF();
}
