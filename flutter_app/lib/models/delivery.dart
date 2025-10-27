class Delivery {
  int idReserva;
  DateTime fechaEntregaReal;
  String? observaciones;

  Delivery({
    required this.idReserva,
    required this.fechaEntregaReal,
    this.observaciones,
  });
}

