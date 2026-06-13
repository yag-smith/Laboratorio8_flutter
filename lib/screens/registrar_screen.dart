import 'package:flutter/cupertino.dart';
import '../models/persona.dart';
import '../data/personas_data.dart';

class RegistrarScreen extends StatefulWidget {
  const RegistrarScreen({super.key});

  @override
  State<RegistrarScreen> createState() => _RegistrarScreenState();
}

class _RegistrarScreenState extends State<RegistrarScreen> {
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _ciudadCtrl = TextEditingController();

  void _registrar() {
    if (_nombreCtrl.text.isEmpty ||
        _apellidoCtrl.text.isEmpty ||
        _correoCtrl.text.isEmpty ||
        _telefonoCtrl.text.isEmpty ||
        _ciudadCtrl.text.isEmpty) {
      _mostrarAlerta('Complete todos los campos');
      return;
    }

    personas.add(Persona(
      nombre: _nombreCtrl.text,
      apellido: _apellidoCtrl.text,
      correo: _correoCtrl.text,
      telefono: _telefonoCtrl.text,
      ciudad: _ciudadCtrl.text,
    ));

    _mostrarAlerta('✅ Persona registrada correctamente');

    _nombreCtrl.clear();
    _apellidoCtrl.clear();
    _correoCtrl.clear();
    _telefonoCtrl.clear();
    _ciudadCtrl.clear();
  }

  void _mostrarAlerta(String mensaje) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        content: Text(mensaje),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Widget _campo({
    required TextEditingController controller,
    required String placeholder,
    required IconData icono,
    TextInputType? keyboardType,
  }) {
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      keyboardType: keyboardType,
      prefix: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Icon(icono),
      ),
      padding: const EdgeInsets.all(12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Persona'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _campo(
                  controller: _nombreCtrl,
                  placeholder: 'Nombre',
                  icono: CupertinoIcons.person,
                ),
                const SizedBox(height: 12),
                _campo(
                  controller: _apellidoCtrl,
                  placeholder: 'Apellido',
                  icono: CupertinoIcons.tag,
                ),
                const SizedBox(height: 12),
                _campo(
                  controller: _correoCtrl,
                  placeholder: 'Correo',
                  icono: CupertinoIcons.mail,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                _campo(
                  controller: _telefonoCtrl,
                  placeholder: 'Teléfono',
                  icono: CupertinoIcons.phone,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                _campo(
                  controller: _ciudadCtrl,
                  placeholder: 'Ciudad',
                  icono: CupertinoIcons.building_2_fill,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    onPressed: _registrar,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.floppy_disk),
                        SizedBox(width: 8),
                        Text('Guardar'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
