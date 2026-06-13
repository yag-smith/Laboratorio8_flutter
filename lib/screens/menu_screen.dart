import 'package:flutter/cupertino.dart';
import '../routes/app_routes.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> opciones = [
      {
        'titulo': 'Registrar',
        'subtitulo': 'Registrar una nueva persona',
        'icono': CupertinoIcons.person_add,
        'ruta': AppRoutes.registrar,
      },
      {
        'titulo': 'Listar Personas',
        'subtitulo': 'Ver todas las personas registradas',
        'icono': CupertinoIcons.person_2_fill,
        'ruta': AppRoutes.listar,
      },
      {
        'titulo': 'Profile',
        'subtitulo': 'Ver mi perfil',
        'icono': CupertinoIcons.person_crop_circle,
        'ruta': AppRoutes.profile,
      },
      {
        'titulo': 'Logout',
        'subtitulo': 'Cerrar sesión',
        'icono': CupertinoIcons.square_arrow_right,
        'ruta': AppRoutes.logout,
      },
    ];

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Menú Principal'),
        automaticallyImplyLeading: false,
      ),
      child: SafeArea(
        child: CupertinoListSection.insetGrouped(
          children: opciones.map((opcion) {
            return CupertinoListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: CupertinoColors.systemIndigo,
                  shape: BoxShape.circle,
                ),
                child: Icon(opcion['icono'], color: CupertinoColors.white),
              ),
              title: Text(
                opcion['titulo'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(opcion['subtitulo']),
              trailing: const Icon(CupertinoIcons.chevron_forward, size: 16),
              onTap: () {
                Navigator.pushNamed(context, opcion['ruta']);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
