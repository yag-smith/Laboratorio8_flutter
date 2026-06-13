import 'package:flutter/cupertino.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, String> miPerfil = {
      'Nombres': 'Yair',
      'Apellidos': 'Araujo',
      'Fecha de Nacimiento': '04/03/2006',
    };

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi Perfil'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 16),
              Container(
                width: 120,
                height: 120,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: CupertinoColors.systemIndigo,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CupertinoIcons.person_fill,
                  size: 80,
                  color: CupertinoColors.white,
                ),
              ),
              const SizedBox(height: 24),
              CupertinoListSection.insetGrouped(
                children: miPerfil.entries.map((entry) {
                  return CupertinoListTile(
                    leading: const Icon(
                      CupertinoIcons.info_circle_fill,
                      color: CupertinoColors.systemIndigo,
                    ),
                    title: Text(
                      entry.key,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.systemIndigo,
                      ),
                    ),
                    subtitle: Text(
                      entry.value,
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
