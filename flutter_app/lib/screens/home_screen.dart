import 'package:flutter/material.dart';
import 'vehicles_screen.dart';
import 'clients_screen.dart';
import 'reservations_screen.dart';
import 'deliveries_screen.dart';
import 'statistics_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alquiler de Autos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _tile(context, 'Vehículos', Icons.directions_car, const VehiclesScreen()),
            _tile(context, 'Clientes', Icons.person, const ClientsScreen()),
            _tile(context, 'Reservas', Icons.event, const ReservationsScreen()),
            _tile(context, 'Entregas', Icons.assignment_return, const DeliveriesScreen()),
            _tile(context, 'Estadísticas', Icons.bar_chart, const StatisticsScreen()),
          ],
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, String title, IconData icon, Widget screen) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [Icon(icon, size: 48, color: Theme.of(context).primaryColor), const SizedBox(height: 8), Text(title, style: const TextStyle(fontSize: 16))],
          ),
        ),
      ),
    );
  }
}

