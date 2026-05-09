import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> opciones = [
      {
        'titulo': 'Registrar',
        'subtitulo': 'Registrar una nueva persona',
        'icono': Icons.person_add,
        'ruta': AppRoutes.registrar,
      },
      {
        'titulo': 'Listar Personas',
        'subtitulo': 'Ver todas las personas registradas',
        'icono': Icons.people,
        'ruta': AppRoutes.listar,
      },
      {
        'titulo': 'Profile',
        'subtitulo': 'Ver mi perfil',
        'icono': Icons.account_circle,
        'ruta': AppRoutes.profile,
      },
      {
        'titulo': 'Logout',
        'subtitulo': 'Cerrar sesión',
        'icono': Icons.logout,
        'ruta': AppRoutes.logout,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: opciones.length,
        itemBuilder: (context, index) {
          final opcion = opciones[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.indigo,
                child: Icon(opcion['icono'], color: Colors.white),
              ),
              title: Text(
                opcion['titulo'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(opcion['subtitulo']),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(context, opcion['ruta']);
              },
            ),
          );
        },
      ),
    );
  }
}