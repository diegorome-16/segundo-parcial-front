class Vehicle {
  int id;
  String marca;
  String modelo;
  int anio;
  bool disponible;

  Vehicle({
    required this.id,
    required this.marca,
    required this.modelo,
    required this.anio,
    this.disponible = true,
  });

  Vehicle copyWith({
    int? id,
    String? marca,
    String? modelo,
    int? anio,
    bool? disponible,
  }) {
    return Vehicle(
      id: id ?? this.id,
      marca: marca ?? this.marca,
      modelo: modelo ?? this.modelo,
      anio: anio ?? this.anio,
      disponible: disponible ?? this.disponible,
    );
  }
}

