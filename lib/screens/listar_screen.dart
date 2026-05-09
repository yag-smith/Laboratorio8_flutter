import 'package:flutter/material.dart';
import '../data/personas_data.dart';

class ListarScreen extends StatelessWidget {
  const ListarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Personas')),
      body: personas.isEmpty
          ? const Center(child: Text('No hay personas registradas'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: personas.length,
              itemBuilder: (context, index) {
                final p = personas[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Text(
                        p.nombre[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      '${p.nombre} ${p.apellido}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('📧 ${p.correo}'),
                        Text('📱 ${p.telefono}'),
                        Text('📍 ${p.ciudad}'),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}