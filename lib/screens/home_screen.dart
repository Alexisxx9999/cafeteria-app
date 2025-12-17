import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cafeteria App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              Navigator.of(context).pushReplacementNamed('/');
            },
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(context, 'Ventas', Icons.shopping_cart, () {
            Navigator.of(context).pushNamed('/sales');
          }),
          _buildMenuItem(context, 'Productos', Icons.inventory, () {
            Navigator.of(context).pushNamed('/products');
          }),
          _buildMenuItem(context, 'Gastos', Icons.money_off, () {
            Navigator.of(context).pushNamed('/expenses');
          }),
          _buildMenuItem(context, 'Insumos', Icons.inventory_2, () {
            Navigator.of(context).pushNamed('/supplies');
          }),
          _buildMenuItem(context, 'Reportes', Icons.bar_chart, () {
            Navigator.of(context).pushNamed('/reports');
          }),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 8),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
