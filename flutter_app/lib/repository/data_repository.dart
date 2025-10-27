import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../models/client.dart';
import '../models/reservation.dart';
import '../models/delivery.dart';

class DataRepository extends ChangeNotifier {
  final List<Vehicle> _vehicles = [];
  final List<Client> _clients = [];
  final List<Reservation> _reservations = [];
  final List<Delivery> _deliveries = [];

  int _vehicleCounter = 1;
  int _clientCounter = 1;
  int _reservationCounter = 1;

  // Vehicles
  List<Vehicle> get vehicles => List.unmodifiable(_vehicles);
  void addVehicle(String marca, String modelo, int anio) {
    _vehicles.add(Vehicle(id: _vehicleCounter++, marca: marca, modelo: modelo, anio: anio));
    notifyListeners();
  }

  void updateVehicle(Vehicle v) {
    final idx = _vehicles.indexWhere((e) => e.id == v.id);
    if (idx != -1) {
      _vehicles[idx] = v;
      notifyListeners();
    }
  }

  void deleteVehicle(int id) {
    _vehicles.removeWhere((v) => v.id == id);
    notifyListeners();
  }

  // Clients
  List<Client> get clients => List.unmodifiable(_clients);
  void addClient(String nombre, String apellido, String documento) {
    _clients.add(Client(id: _clientCounter++, nombre: nombre, apellido: apellido, documento: documento));
    notifyListeners();
  }

  void updateClient(Client c) {
    final idx = _clients.indexWhere((e) => e.id == c.id);
    if (idx != -1) {
      _clients[idx] = c;
      notifyListeners();
    }
  }

  void deleteClient(int id) {
    _clients.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  // Reservations
  List<Reservation> get reservations => List.unmodifiable(_reservations);

  List<Reservation> get activeReservations => _reservations.where((r) => !r.entregada).toList();

  void addReservation(int idCliente, int idVehiculo, DateTime inicio, DateTime fin) {
    // mark vehicle unavailable
    final vehIdx = _vehicles.indexWhere((v) => v.id == idVehiculo);
    if (vehIdx == -1) return;
    _vehicles[vehIdx] = _vehicles[vehIdx].copyWith(disponible: false);

    _reservations.add(Reservation(
      idReserva: _reservationCounter++,
      idCliente: idCliente,
      idVehiculo: idVehiculo,
      fechaInicio: inicio,
      fechaFin: fin,
    ));
    notifyListeners();
  }

  void completeReservation(int idReserva, DateTime fechaEntregaReal, {String? observaciones}) {
    final idx = _reservations.indexWhere((r) => r.idReserva == idReserva);
    if (idx == -1) return;
    _reservations[idx] = _reservations[idx].copyWith(entregada: true);

    // mark vehicle available
    final vehIdx = _vehicles.indexWhere((v) => v.id == _reservations[idx].idVehiculo);
    if (vehIdx != -1) {
      _vehicles[vehIdx] = _vehicles[vehIdx].copyWith(disponible: true);
    }

    _deliveries.add(Delivery(idReserva: idReserva, fechaEntregaReal: fechaEntregaReal, observaciones: observaciones));
    notifyListeners();
  }

  // Deliveries
  List<Delivery> get deliveries => List.unmodifiable(_deliveries);

  // Filters / helpers
  List<Vehicle> filterVehicles({String? query}) {
    if (query == null || query.trim().isEmpty) return vehicles;
    final q = query.toLowerCase();
    return vehicles.where((v) => v.marca.toLowerCase().contains(q) || v.modelo.toLowerCase().contains(q)).toList();
  }

  List<Client> filterClients({String? query}) {
    if (query == null || query.trim().isEmpty) return clients;
    final q = query.toLowerCase();
    return clients.where((c) => c.nombre.toLowerCase().contains(q) || c.documento.toLowerCase().contains(q)).toList();
  }

  List<Vehicle> availableVehicles() => _vehicles.where((v) => v.disponible).toList();

  // Statistics
  int get totalActiveReservations => activeReservations.length;

  int get totalAvailableVehicles => availableVehicles().length;

  String? get clientWithMostReservations {
    if (_clients.isEmpty) return null;
    final Map<int, int> counts = {};
    for (var r in _reservations) {
      counts[r.idCliente] = (counts[r.idCliente] ?? 0) + 1;
    }
    if (counts.isEmpty) return null;
    final sorted = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final id = sorted.first.key;
    final client = _clients.firstWhere((c) => c.id == id, orElse: () => _clients.first);
    return '${client.nombre} ${client.apellido} (${sorted.first.value})';
  }

  // Seed sample data (optional)
  void seedSample() {
    if (_vehicles.isNotEmpty || _clients.isNotEmpty) return;
    addVehicle('Toyota', 'Corolla', 2019);
    addVehicle('Ford', 'Fiesta', 2018);
    addVehicle('Nissan', 'Sentra', 2020);

    addClient('Juan', 'Pérez', '12345678');
    addClient('María', 'Gómez', '87654321');
  }
}

