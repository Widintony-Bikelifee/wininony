import os
import shutil

# Remove dean_of_students
if os.path.exists('./lib/presentation/dean_of_students'):
    shutil.rmtree('./lib/presentation/dean_of_students')

# Remove duplicate and unneeded files
to_remove = [
    './lib/presentation/student/pages/messageStudent.dart',
    './lib/presentation/student/widgets/app_bar_global.dart'
]
for f in to_remove:
    if os.path.exists(f):
        os.remove(f)

files_to_modify = {
    "lib/presentation/auth/login_screen.dart": """import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _cedulaController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _validarCampos() => _cedulaController.text.isNotEmpty && _passwordController.text.isNotEmpty;

  void _iniciarSesion() {
    if (_validarCampos()) {
      // TODO: llama auth_repository.loginConCedula()
      // redirige según usuario.rol a su Dashboard correspondiente
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: _cedulaController, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Cédula')),
          TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Contraseña')),
          TextButton(onPressed: () {}, child: Text('¿Olvidó su contraseña?')),
          ElevatedButton(onPressed: _iniciarSesion, child: Text('Ingresar')),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/student/student_dashboard.dart": """import 'package:flutter/material.dart';
import 'pages/home_student.dart';
import 'pages/notas_student.dart';
import 'pages/attendance_student.dart';
import 'pages/horario_student.dart';
import 'pages/credencial_student.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Notas'),
          BottomNavigationBarItem(icon: Icon(Icons.check), label: 'Asistencia'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Horario'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/student/pages/home_student.dart": """import 'package:flutter/material.dart';

class HomeStudent extends StatelessWidget {
  const HomeStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Text('Bienvenido Estudiante'),
          Chip(label: Text('8° — 801')),
          Chip(label: Text('Dir. de grupo: Prof. Martínez')),
          Card(child: Text('Resumen académico (promedio + asistencia del período actual)')),
          Card(child: Text('Últimas notas registradas (lista de materias con última nota)')),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/student/pages/notas_student.dart": """import 'package:flutter/material.dart';

class NotasStudent extends StatelessWidget {
  const NotasStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(children: [Chip(label: Text('P1')), Chip(label: Text('P2')), Chip(label: Text('P3')), Chip(label: Text('P4'))]),
          Card(child: Text('Promedio general del período seleccionado')),
          Expanded(child: ListView(children: [Text('Lista expandible de materias (verde >= 3.0, rojo < 3.0)')])),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/student/pages/attendance_student.dart": """import 'package:flutter/material.dart';

class AttendanceStudent extends StatelessWidget {
  const AttendanceStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Asistencia - Estado: Excusado (morado/índigo)')),
    );
  }
}
""",
    "lib/presentation/parent/parent_dashboard.dart": """import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green, // AppColors.primaryGreen
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Notas'),
          BottomNavigationBarItem(icon: Icon(Icons.check), label: 'Asistencia'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notificaciones'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/parent/pages/perfil_parent.dart": """import 'package:flutter/material.dart';

class PerfilParent extends StatelessWidget {
  const PerfilParent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Nombre (solo lectura)'),
          TextField(decoration: InputDecoration(labelText: 'Teléfono')),
          TextField(decoration: InputDecoration(labelText: 'Dirección')),
          ElevatedButton(onPressed: () {}, child: Text('Guardar')),
          ElevatedButton(onPressed: () {}, child: Text('Cerrar Sesión')),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/parent/pages/attendance_parent.dart": """import 'package:flutter/material.dart';

class AttendanceParent extends StatelessWidget {
  const AttendanceParent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          TextField(decoration: InputDecoration(labelText: 'Cédula del solicitante')),
          TextField(decoration: InputDecoration(labelText: 'Nombre completo del solicitante'), readOnly: true),
          TextField(decoration: InputDecoration(labelText: 'Teléfono de contacto')),
          Text('DatePicker: Fecha de ausencia'),
          TextField(decoration: InputDecoration(labelText: 'Motivo')),
          TextField(decoration: InputDecoration(labelText: 'Observaciones')),
          Text('FilePicker/ImagePicker: Adjuntar evidencia'),
          ElevatedButton(onPressed: () {}, child: Text('Enviar Solicitud -> estado pendiente')),
          Text('Mis permisos: Badge de estado (Pendiente, Aprobado, Rechazado)'),
        ],
      ),
    );
  }
}
""",
    "lib/presentation/parent/pages/notification_parent.dart": """import 'package:flutter/material.dart';

class NotificationParent extends StatelessWidget {
  const NotificationParent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Text('1. Comunicados (Rector/Coordinador)'),
          Text('2. Convivencias (Coordinadora)'),
          Text('3. Compromisos activos'),
          Text('4. Seguimientos (Director Grupo)'),
          Text('5. Observaciones del día'),
          Text('6. Citaciones pendientes'),
        ],
      ),
    );
  }
}
"""
}

for path, content in files_to_modify.items():
    full_path = os.path.join(".", path)
    os.makedirs(os.path.dirname(full_path), exist_ok=True)
    with open(full_path, "w", encoding="utf-8") as f:
        f.write(content)
print("Archivos modificados exitosamente.")
