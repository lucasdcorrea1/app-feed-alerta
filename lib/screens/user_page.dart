// lib/widgets/user_page.dart
import 'package:flutter/material.dart';
import 'login_screen.dart';

class UserPage extends StatelessWidget {
  const UserPage({Key? key}) : super(key: key);

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Icon(icon, size: 28, color: color),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(label, style: TextStyle(color: color.withOpacity(0.8))),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    // Exemplos de métricas de estudo
    const totalToday = '3h 45m';
    const sessionsToday = '5';
    const currentStreak = '12 dias';

    // Caminho do asset declarado no pubspec.yaml
    const avatarAsset = 'assets/logo.png';

    return Scaffold(
      body: Column(
        children: [
          // Cabeçalho com foto de perfil e gradiente
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 48, bottom: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [c.primaryContainer, c.primaryContainer.withOpacity(0.7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                // Avatar com asset image
                Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      avatarAsset,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Maria Oliveira',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'maria.oliveira@exemplo.com',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          // Estatísticas de estudo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                _buildStatCard('Total hoje', totalToday, Icons.timer, Colors.greenAccent),
                const SizedBox(width: 12),
                _buildStatCard('Sessões', sessionsToday, Icons.playlist_add_check, Colors.blueAccent),
                const SizedBox(width: 12),
                _buildStatCard('Streak', currentStreak, Icons.whatshot, Colors.deepOrangeAccent),
              ],
            ),
          ),

          // Seção de opções
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 1,
                  child: ListTile(
                    leading: Icon(Icons.timeline, color: c.secondary),
                    title: const Text('Histórico de Estudo'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 1,
                  child: ListTile(
                    leading: const Icon(Icons.settings, color: Colors.tealAccent),
                    title: const Text('Configurações'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 1,
                  child: ListTile(
                    leading: const Icon(Icons.help_outline, color: Colors.amberAccent),
                    title: const Text('Ajuda & Suporte'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),

          // Botão de logout suave e contrastante
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Sair da Conta'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: c.primaryContainer, // texto e ícone
                  side: BorderSide(color: c.primaryContainer.withOpacity(0.7)),
                  backgroundColor: c.surface,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
