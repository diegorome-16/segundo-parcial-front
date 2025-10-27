// dart
class Reservation {
  final int idReserva;
  final int idCliente;
  final int idVehiculo;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final bool entregada;

  Reservation({
    required this.idReserva,
    required this.idCliente,
    required this.idVehiculo,
    required this.fechaInicio,
    required this.fechaFin,
    this.entregada = false,
  });

  Reservation copyWith({
    int? idReserva,
    int? idCliente,
    int? idVehiculo,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    bool? entregada,
  }) {
    return Reservation(
      idReserva: idReserva ?? this.idReserva,
      idCliente: idCliente ?? this.idCliente,
      idVehiculo: idVehiculo ?? this.idVehiculo,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      entregada: entregada ?? this.entregada,
    );
  }

  Map<String, dynamic> toJson() => {
    'idReserva': idReserva,
    'idCliente': idCliente,
    'idVehiculo': idVehiculo,
    'fechaInicio': fechaInicio.toIso8601String(),
    'fechaFin': fechaFin.toIso8601String(),
    'entregada': entregada,
  };

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      idReserva: json['idReserva'] as int,
      idCliente: json['idCliente'] as int,
      idVehiculo: json['idVehiculo'] as int,
      fechaInicio: DateTime.parse(json['fechaInicio'] as String),
      fechaFin: DateTime.parse(json['fechaFin'] as String),
      entregada: json['entregada'] as bool? ?? false,
    );
  }
}
