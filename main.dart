void main() {
  Cliente cliente1 = Cliente(
    name_cliente: 'luis daniel',
    age_cliente: 34,
    city_cliente: 'Cartagena',
  );

  print(cliente1);

  Cliente cliente2 = Cliente.fromJson({
    'nombre': 'jose luis',
    'edad': 40,
    'ciudad': 'cali',
  });

  print(cliente2);

  print(saludar());
  print(sumar(13, 29));

  print(saludo2());
  print(sumar2(7, 25));
}

class Cliente {
  String name_cliente;
  int age_cliente;
  String city_cliente;

  Cliente({
    required this.name_cliente,
    required this.age_cliente,
    required this.city_cliente,
  });

  Cliente.fromJson(Map<String, dynamic> json)
      : name_cliente = json['nombre'] ?? 'Sin nombre',
        age_cliente = json['edad'] ?? 0,
        city_cliente = json['ciudad'] ?? 'Sin ciudad';

  @override
  String toString() {
    return 'Cliente: $name_cliente, Edad: $age_cliente, Ciudad: $city_cliente';
  }
}

String saludar() {
  return 'Hola mundo, desde el furuto';
}

int sumar(int a, int b) {
  return a + b;
}

String saludo2() => 'Hola mundo , desde el pasado';

int sumar2(int a, int b) => a + b;