import 'package:flutter/cupertino.dart';
import '../data/personas_data.dart';

class ListarScreen extends StatelessWidget {
  const ListarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Lista de Personas'),
      ),
      child: SafeArea(
        child: personas.isEmpty
            ? const Center(child: Text('No hay personas registradas'))
            : SingleChildScrollView(
                child: CupertinoListSection.insetGrouped(
                  children: personas.map((p) {
                    return CupertinoListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: CupertinoColors.systemIndigo,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          p.nombre[0].toUpperCase(),
                          style: const TextStyle(
                            color: CupertinoColors.white,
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
                    );
                  }).toList(),
                ),
              ),
      ),
    );
  }
}
