import 'package:flutter/material.dart';
import 'package:wininony/shared/widgets/app_bar_global.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState
    extends State<ProfilePage> {

  final TextEditingController nameController =
      TextEditingController(
    text: 'Juan Pérez',
  );

  final TextEditingController emailController =
      TextEditingController(
    text: 'juan@email.com',
  );

  final TextEditingController phoneController =
      TextEditingController(
    text: '3001234567',
  );

  final String role = 'Acudiente';

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      title: const Text('Perfil'),
      centerTitle: true,
    );
    return Scaffold(
      appBar: AppBarGlobal(
        userName: 'Widinton Taimbud',
        rolUser: role,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            // FOTO DE PERFIL
            CircleAvatar(
              radius: 60,
              backgroundColor:
                  Colors.blue.shade100,
              child: const Icon(
                Icons.person,
                size: 70,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 16),

            // NOMBRE
            Text(
              nameController.text,
              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            // NOMBRE EDITABLE
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: TextField(
                  controller:
                      nameController,
                  decoration:
                      const InputDecoration(
                    labelText: 'Nombre',
                    border:
                        OutlineInputBorder(),
                    prefixIcon:
                        Icon(Icons.person),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // CORREO
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: TextField(
                  controller:
                      emailController,
                  enabled: false,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Correo Electrónico',
                    border:
                        OutlineInputBorder(),
                    prefixIcon:
                        Icon(Icons.email),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color:
                    Colors.orange.shade100,
                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.orange,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Para cambiar el correo electrónico debe acercarse a secretaría.',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // TELEFONO
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: TextField(
                  controller:
                      phoneController,
                  keyboardType:
                      TextInputType.phone,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Teléfono',
                    border:
                        OutlineInputBorder(),
                    prefixIcon:
                        Icon(Icons.phone),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ROL
            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.badge),
                title:
                    const Text('Rol'),
                subtitle: Text(role),
              ),
            ),

            const SizedBox(height: 24),

            // GUARDAR
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {

                  // TODO:
                  // guardar cambios

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Cambios guardados',
                      ),
                    ),
                  );
                },
                icon:
                    const Icon(Icons.save),
                label: const Text(
                  'Guardar Cambios',
                ),
                style:
                    ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    vertical: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // CERRAR SESION
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {

                  // TODO:
                  // cerrar sesión

                },
                icon:
                    const Icon(Icons.logout),
                label: const Text(
                  'Cerrar Sesión',
                ),
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.red,
                  foregroundColor:
                      Colors.white,
                  padding:
                      const EdgeInsets
                          .symmetric(
                    vertical: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // VOLVER
            TextButton.icon(
              onPressed: () {

                Navigator.pop(context);

              },
              icon: const Icon(
                Icons.arrow_back,
              ),
              label: const Text(
                'Volver al Inicio',
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}