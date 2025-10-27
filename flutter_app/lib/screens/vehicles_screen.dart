import '../models/vehicle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../repository/data_repository.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  String filter = '';

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<DataRepository>(context);
    final list = repo.filterVehicles(query: filter);
    return Scaffold(
      appBar: AppBar(title: const Text('Vehículos')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Filtrar por marca o modelo'),
              onChanged: (v) => setState(() => filter = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final v = list[i];
                  return Card(
                    child: ListTile(
                      title: Text('${v.marca} ${v.modelo} (${v.anio})'),
                      subtitle: Text('ID: ${v.id} • Disponible: ${v.disponible ? 'Sí' : 'No'}'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(onPressed: () => _showEditDialog(context, repo, v), icon: const Icon(Icons.edit)),
                        IconButton(onPressed: () => repo.deleteVehicle(v.id), icon: const Icon(Icons.delete)),
                      ]),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, repo),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context, DataRepository repo) {
    final marcaC = TextEditingController();
    final modeloC = TextEditingController();
    final anioC = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Agregar vehículo'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: marcaC, decoration: const InputDecoration(labelText: 'Marca')),
              TextField(controller: modeloC, decoration: const InputDecoration(labelText: 'Modelo')),
              TextField(controller: anioC, decoration: const InputDecoration(labelText: 'Año'), keyboardType: TextInputType.number),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              final anio = int.tryParse(anioC.text) ?? 0;
              repo.addVehicle(marcaC.text, modeloC.text, anio);
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          )
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, DataRepository repo, Vehicle v) {
    final marcaC = TextEditingController(text: v.marca);
    final modeloC = TextEditingController(text: v.modelo);
    final anioC = TextEditingController(text: v.anio.toString());
    bool disponible = v.disponible;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Editar vehículo'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: marcaC, decoration: const InputDecoration(labelText: 'Marca')),
              TextField(controller: modeloC, decoration: const InputDecoration(labelText: 'Modelo')),
              TextField(controller: anioC, decoration: const InputDecoration(labelText: 'Año'), keyboardType: TextInputType.number),
              Row(children: [const Text('Disponible'), Checkbox(value: disponible, onChanged: (v) => setState(() => disponible = v ?? false))])
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              final anio = int.tryParse(anioC.text) ?? v.anio;
              repo.updateVehicle(v.copyWith(marca: marcaC.text, modelo: modeloC.text, anio: anio, disponible: disponible));
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          )
        ],
      ),
    );
  }
}


