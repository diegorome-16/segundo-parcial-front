import 'package:flutter_test/flutter_test.dart';
import 'package:alquiler_autos/repository/data_repository.dart';

void main() {
  test('DataRepository basic flow', () {
    final repo = DataRepository();
    repo.addVehicle('TestMarca', 'TestModelo', 2021);
    repo.addClient('Ana', 'Lopez', '1111');

    expect(repo.vehicles.length, 1);
    expect(repo.clients.length, 1);

    final vehId = repo.vehicles.first.id;
    final cliId = repo.clients.first.id;

    repo.addReservation(cliId, vehId, DateTime.now(), DateTime.now().add(Duration(days: 2)));
    expect(repo.reservations.length, 1);
    expect(repo.vehicles.first.disponible, false);

    final resId = repo.reservations.first.idReserva;
    repo.completeReservation(resId, DateTime.now());
    expect(repo.reservations.first.entregada, true);
    expect(repo.vehicles.first.disponible, true);
  });
}

