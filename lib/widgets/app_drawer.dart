import 'package:flutter/material.dart';
import 'drawer_item.dart';

class AppDrawer extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  const AppDrawer({required this.selectedIndex, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Drawer(
      backgroundColor: scheme.surface,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
            ),
            accountName: const Text(
              'Usuário Premium',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text('user@email.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: scheme.primary,
              child: const Icon(Icons.person, size: 40, color: Colors.black),
            ),
          ),
          _buildSectionTitle('Menu', scheme),
          DrawerItem(
            icon: Icons.rss_feed_outlined,
            label: 'Feed',
            selected: selectedIndex == 0,
            onTap: () => onTap(0),
          ),
          DrawerItem(
            icon: Icons.create_outlined,
            label: 'Publicar',
            selected: selectedIndex == 1,
            onTap: () => onTap(1),
          ),
          DrawerItem(
            icon: Icons.summarize_outlined,
            label: 'Resumo',
            selected: selectedIndex == 2,
            onTap: () => onTap(2),
          ),
          const Divider(indent: 16, endIndent: 16, color: Colors.white24),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Configurações',
              style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
          DrawerItem(
            icon: Icons.settings,
            label: 'Ajustes',
            selected: false,
            onTap: () {}, // Exemplo, pode abrir tela de configurações
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, ColorScheme scheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: scheme.primary,
        ),
      ),
    );
  }
}
