import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../repository/data_repository.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<DataRepository>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Estadísticas')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _statCard('Reservas activas', repo.totalActiveReservations.toString()),
            _statCard('Vehículos disponibles', repo.totalAvailableVehicles.toString()),
            _statCard('Cliente con más reservas', repo.clientWithMostReservations ?? 'N/A'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => repo.seedSample(), child: const Text('Sembrar datos de ejemplo'))
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value) => Card(
        child: ListTile(
          title: Text(title),
          trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      );
}

