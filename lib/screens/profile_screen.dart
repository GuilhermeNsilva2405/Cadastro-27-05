import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil do Técnico'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF1B5E20),
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'João da Silva',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Especialidade: Redes e Hardware',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 32),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.badge, color: Color(0xFF1B5E20)),
              title: const Text('Matrícula'),
              subtitle: const Text('TEC-2026-042'),
            ),
            ListTile(
              leading: const Icon(Icons.email, color: Color(0xFF1B5E20)),
              title: const Text('E-mail'),
              subtitle: const Text('joao.silva@techservice.com'),
            ),
            ListTile(
              leading: const Icon(Icons.phone, color: Color(0xFF1B5E20)),
              title: const Text('Telefone'),
              subtitle: const Text('(11) 99999-0000'),
            ),
            ListTile(
              leading: const Icon(Icons.location_on, color: Color(0xFF1B5E20)),
              title: const Text('Unidade'),
              subtitle: const Text('Bloco Técnico B'),
            ),
            const Divider(),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Edição de perfil em desenvolvimento.'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B5E20),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 32),
              ),
              icon: const Icon(Icons.edit),
              label: const Text(
                'Editar Perfil',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}