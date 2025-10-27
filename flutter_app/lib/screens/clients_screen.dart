import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../repository/data_repository.dart';
import '../models/client.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  String filter = '';

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<DataRepository>(context);
    final list = repo.filterClients(query: filter);
    return Scaffold(
      appBar: AppBar(title: const Text('Clientes')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Filtrar por nombre o documento'),
              onChanged: (v) => setState(() => filter = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final c = list[i];
                  return Card(
                    child: ListTile(
                      title: Text('${c.nombre} ${c.apellido}'),
                      subtitle: Text('ID: ${c.id} • Doc: ${c.documento}'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(onPressed: () => _showEditDialog(context, repo, c), icon: const Icon(Icons.edit)),
                        IconButton(onPressed: () => repo.deleteClient(c.id), icon: const Icon(Icons.delete)),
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
    final nombreC = TextEditingController();
    final apellidoC = TextEditingController();
    final docC = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Agregar cliente'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nombreC, decoration: const InputDecoration(labelText: 'Nombre')),
              TextField(controller: apellidoC, decoration: const InputDecoration(labelText: 'Apellido')),
              TextField(controller: docC, decoration: const InputDecoration(labelText: 'Documento')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              repo.addClient(nombreC.text, apellidoC.text, docC.text);
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          )
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, DataRepository repo, Client c) {
    final nombreC = TextEditingController(text: c.nombre);
    final apellidoC = TextEditingController(text: c.apellido);
    final docC = TextEditingController(text: c.documento);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Editar cliente'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nombreC, decoration: const InputDecoration(labelText: 'Nombre')),
              TextField(controller: apellidoC, decoration: const InputDecoration(labelText: 'Apellido')),
              TextField(controller: docC, decoration: const InputDecoration(labelText: 'Documento')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              repo.updateClient(c.copyWith(nombre: nombreC.text, apellido: apellidoC.text, documento: docC.text));
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          )
        ],
      ),
    );
  }
}