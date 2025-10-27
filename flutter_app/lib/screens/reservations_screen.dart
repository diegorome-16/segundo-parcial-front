// dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../repository/data_repository.dart';
import '../models/reservation.dart';

class ReservationsScreen extends StatefulWidget {
  const ReservationsScreen({super.key});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen> {
  int? selectedClient;
  int? selectedVehicle;
  DateTime? inicio;
  DateTime? fin;

  Future<void> _pickDate(BuildContext context, bool isInicio) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked == null) return;
    setState(() {
      if (isInicio) inicio = picked; else fin = picked;
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<DataRepository>(context);
    final vehicles = repo.vehicles;
    final clients = repo.clients;
    final reservations = repo.reservations;
    return Scaffold(
      appBar: AppBar(title: const Text('Reservas')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButton<int?>(
              value: selectedClient,
              hint: const Text('Seleccionar cliente'),
              items: clients.map((c) => DropdownMenuItem(value: c.id, child: Text('${c.nombre} ${c.apellido}'))).toList(),
              onChanged: (v) => setState(() => selectedClient = v),
            ),
            DropdownButton<int?>(
              value: selectedVehicle,
              hint: const Text('Seleccionar vehículo'),
              items: vehicles.where((v){
                // Filtrar solo vehículos disponibles
                return v.disponible;
              }).map((v) => DropdownMenuItem(value: v.id, child: Text('${v.marca} ${v.modelo}'))).toList(),
              onChanged: (v) => setState(() => selectedVehicle = v),
            ),
            Row(children: [
              Expanded(child: Text(inicio == null ? 'Fecha inicio' : 'Inicio: ${inicio!.toLocal().toString().split(' ')[0]}')),
              TextButton(onPressed: () => _pickDate(context, true), child: const Text('Seleccionar')),
            ]),
            Row(children: [
              Expanded(child: Text(fin == null ? 'Fecha fin' : 'Fin: ${fin!.toLocal().toString().split(' ')[0]}')),
              TextButton(onPressed: () => _pickDate(context, false), child: const Text('Seleccionar')),
            ]),
            ElevatedButton(
              onPressed: (selectedClient != null && selectedVehicle != null && inicio != null && fin != null)
                  ? () {
                repo.addReservation(selectedClient!, selectedVehicle!, inicio!, fin!);
                setState(() {
                  selectedClient = null;
                  selectedVehicle = null;
                  inicio = null;
                  fin = null;
                });
              }
                  : null,
              child: const Text('Registrar reserva'),
            ),
            const SizedBox(height: 12),
            const Text('Reservas', style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: reservations.length,
                itemBuilder: (_, i) {
                  final r = reservations[i];
                  final cliente = repo.clients.firstWhere((c) => c.id == r.idCliente, orElse: () => repo.clients.first);
                  final veh = repo.vehicles.firstWhere((v) => v.id == r.idVehiculo, orElse: () => repo.vehicles.first);
                  return Card(
                    child: ListTile(
                      title: Text('Reserva ${r.idReserva} - ${cliente.nombre} ${cliente.apellido}'),
                      subtitle: Text('Vehículo: ${veh.marca} ${veh.modelo} • ${r.fechaInicio.toLocal().toString().split(' ')[0]} -> ${r.fechaFin.toLocal().toString().split(' ')[0]} • Entregada: ${r.entregada ? 'Sí' : 'No'}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
