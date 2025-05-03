import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/link_button.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  static const double _mainNavHeight = 56.0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final scaffoldBg = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumo'),
        backgroundColor: scaffoldBg,
        elevation: 0,
      ),
      body: Container(
        color: scaffoldBg, // ✅ usa a cor certa
        child: ListView(
          padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + _mainNavHeight + 24),
          children: [
            Text(
              'Resumo do Dia',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: cs.primary,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              '28 de abril de 2025',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: cs.onBackground.withOpacity(0.6),
                  ),
            ),
            const SizedBox(height: 24),

            Card(
              color: cs.surface,
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nenhuma notícia disponível hoje',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: cs.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Sem lançamentos econômicos importantes. Aproveite o intervalo para revisar sua estratégia e se preparar para as próximas oportunidades.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),
            _sectionTitle(context, '⚡ Estratégias de Trading'),
            const SizedBox(height: 24),

            _infoWithLink(
              context,
              icon: LucideIcons.trendingUp,
              title: 'Previsão',
              text: 'Antecipe o movimento do mercado com análises de cenários antes da divulgação das notícias.',
              link: 'Ver Módulo 6',
            ),

            _infoWithLink(
              context,
              icon: LucideIcons.zap,
              title: 'Explosão',
              text: 'Capture movimentos rápidos imediatamente após a divulgação de dados.',
              link: 'Ver Módulo 7',
            ),

            _infoWithLink(
              context,
              icon: LucideIcons.refreshCw,
              title: 'Retração',
              text: 'Aproveite a correção de preço depois da reação inicial para entradas seguras.',
              link: 'Ver Módulo 8',
            ),

            const SizedBox(height: 32),
            _sectionTitle(context, '💡 Dica Especial'),
            const SizedBox(height: 20),

            _infoWithLink(
              context,
              icon: LucideIcons.lightbulb,
              title: 'Brecha do Meio-Dia',
              text: 'Mesmo em dias sem grandes notícias, você pode lucrar com a estratégia da Brecha do Meio-Dia.',
              link: 'Ver Módulo X',
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final cs = Theme.of(context).colorScheme;
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: cs.secondary,
            fontWeight: FontWeight.w700,
          ),
    );
  }

Widget _infoWithLink(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String text,
  required String link,
}) {
  final cs = Theme.of(context).colorScheme;

  return Card(
    color: cs.surfaceVariant,
    elevation: 2,
    margin: const EdgeInsets.only(bottom: 24),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cs.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: cs.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: cs.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      text,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: LinkButton(label: link),
          ),
        ],
      ),
    ),
  );
}
}
