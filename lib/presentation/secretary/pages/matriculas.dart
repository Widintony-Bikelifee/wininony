import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';

class MatriculasPage extends StatefulWidget {
  const MatriculasPage({super.key});

  @override
  State<MatriculasPage> createState() => _MatriculasPageState();
}

class _MatriculasPageState extends State<MatriculasPage> {
  final _formKey = GlobalKey<FormState>();

  // Estudiante
  final _estNombreCtrl = TextEditingController();
  final _estDocCtrl = TextEditingController();
  final _estEmailCtrl = TextEditingController();
  String _estGrado = '801';

  // Acudiente
  final _acuNombreCtrl = TextEditingController();
  final _acuDocCtrl = TextEditingController();
  final _acuEmailCtrl = TextEditingController();
  final _acuTelCtrl = TextEditingController();
  final _acuDirCtrl = TextEditingController();

  final List<String> _grados = ['801', '901', '1001', '1101'];

  @override
  void dispose() {
    _estNombreCtrl.dispose();
    _estDocCtrl.dispose();
    _estEmailCtrl.dispose();
    _acuNombreCtrl.dispose();
    _acuDocCtrl.dispose();
    _acuEmailCtrl.dispose();
    _acuTelCtrl.dispose();
    _acuDirCtrl.dispose();
    super.dispose();
  }

  void _guardarMatricula() {
    if (!_formKey.currentState!.validate()) return;

    // Simular guardado
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Matrícula registrada exitosamente (Estudiante-Acudiente enlazados)'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );

    // Limpiar formulario
    _estNombreCtrl.clear();
    _estDocCtrl.clear();
    _estEmailCtrl.clear();
    _acuNombreCtrl.clear();
    _acuDocCtrl.clear();
    _acuEmailCtrl.clear();
    _acuTelCtrl.clear();
    _acuDirCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Registro de Matrícula'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Sección Estudiante
              const Text(
                'DATOS DEL ESTUDIANTE',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryRed, letterSpacing: 1),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Nombre Completo',
                controller: _estNombreCtrl,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el nombre' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Documento de Identidad',
                controller: _estDocCtrl,
                keyboardType: TextInputType.number,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el documento' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Correo Electrónico',
                controller: _estEmailCtrl,
                keyboardType: TextInputType.emailAddress,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el correo' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _estGrado,
                decoration: const InputDecoration(labelText: 'Grado / Curso de Matrícula'),
                items: _grados.map((g) => DropdownMenuItem(value: g, child: Text('Grupo $g'))).toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _estGrado = val;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              const Divider(thickness: 1.5),
              const SizedBox(height: 12),

              // Sección Acudiente
              const Text(
                'DATOS DEL ACUDIENTE (VINCULADO)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryGreen, letterSpacing: 1),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Nombre Completo del Acudiente',
                controller: _acuNombreCtrl,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el nombre' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Documento del Acudiente',
                controller: _acuDocCtrl,
                keyboardType: TextInputType.number,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el documento' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Correo Electrónico del Acudiente',
                controller: _acuEmailCtrl,
                keyboardType: TextInputType.emailAddress,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el correo' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Teléfono de Contacto',
                controller: _acuTelCtrl,
                keyboardType: TextInputType.phone,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el teléfono' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Dirección de Residencia',
                controller: _acuDirCtrl,
                validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese la dirección' : null,
              ),
              const SizedBox(height: 30),

              CustomButton(
                text: 'Registrar Matrícula',
                onPressed: _guardarMatricula,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
