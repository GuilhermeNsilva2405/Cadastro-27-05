import 'package:flutter/material.dart';
import '../database/database.dart';
import '../model/service_order.dart';
import 'cadastro_order_modal.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Database _db = Database();
  List<ServiceOrder> _serviceOrders = [];

  @override
  void initState() {
    super.initState();
    _serviceOrders = _db.getOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechService Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Painel de Atividades',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Olá, Técnico. Veja os seus chamados para hoje:'),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _serviceOrders.length,
                itemBuilder: (context, index) {
                  final os = _serviceOrders[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: _buildStatusIcon(os.status),
                      title: Text(
                        '${os.id} - ${os.client}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(os.desc),
                      trailing: _buildStatusChip(os.status),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final ServiceOrder? novaOS =
              await showModalBottomSheet<ServiceOrder>(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const CadastroOrderModal(),
          );

          if (novaOS != null) {
            setState(() {
              _db.addOrder(novaOS);
              _serviceOrders = _db.getOrders();
            });

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Ordem de serviço salva com sucesso!'),
              ),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatusIcon(String status) {
    switch (status) {
      case 'Em Andamento':
        return const CircleAvatar(
          backgroundColor: Colors.orange,
          child: Icon(Icons.autorenew, color: Colors.white, size: 18),
        );
      case 'Concluída':
        return const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(Icons.check_circle, color: Colors.white, size: 18),
        );
      default:
        return const CircleAvatar(
          backgroundColor: Colors.grey,
          child: Icon(Icons.info_outline, color: Colors.white, size: 18),
        );
    }
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'Em Andamento':
        color = Colors.orange;
        break;
      case 'Concluída':
        color = Colors.green;
        break;
      default:
        color = Colors.grey;
    }
    return Chip(
      label: Text(status, style: const TextStyle(color: Colors.white, fontSize: 12)),
      backgroundColor: color,
    );
  }
}