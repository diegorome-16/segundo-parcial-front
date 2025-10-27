import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/reservation.dart';
import '../repository/data_repository.dart';

class DeliveriesScreen extends StatelessWidget {
  const DeliveriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<DataRepository>(context);
    final active = repo.activeReservations;
    return Scaffold(
      appBar: AppBar(title: const Text('Entregas')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Text('Reservas pendientes por entrega', style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: active.length,
                itemBuilder: (_, i) {
                  final r = active[i];
                  final cliente = repo.clients.firstWhere((c) => c.id == r.idCliente, orElse: () => repo.clients.first);
                  final veh = repo.vehicles.firstWhere((v) => v.id == r.idVehiculo, orElse: () => repo.vehicles.first);
                  return Card(
                    child: ListTile(
                      title: Text('Reserva ${r.idReserva} - ${cliente.nombre} ${cliente.apellido}'),
                      subtitle: Text('Vehículo: ${veh.marca} ${veh.modelo} • ${r.fechaInicio.toLocal().toString().split(' ')[0]} -> ${r.fechaFin.toLocal().toString().split(' ')[0]}'),
                      trailing: ElevatedButton(
                        child: const Text('Registrar entrega'),
                        onPressed: () => _confirmDelivery(context, repo, r.idReserva),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  void _confirmDelivery(BuildContext context, DataRepository repo, int idReserva) {
    final obsC = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Entrega de vehículo'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: obsC, decoration: const InputDecoration(labelText: 'Observaciones (opcional)'))]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              repo.completeReservation(idReserva, DateTime.now(), observaciones: obsC.text);
              Navigator.pop(context);
            },
            child: const Text('Confirmar'),
          )
        ],
      ),
    );
  }
}

