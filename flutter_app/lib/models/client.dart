class Client {
  int id;
  String nombre;
  String apellido;
  String documento;

  Client({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.documento,
  });

  Client copyWith({
    int? id,
    String? nombre,
    String? apellido,
    String? documento,
  }) {
    return Client(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      documento: documento ?? this.documento,
    );
  }
}

