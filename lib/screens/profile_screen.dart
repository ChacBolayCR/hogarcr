import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/app_config.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import 'advisor_panel_screen.dart';
import 'favorites_screen.dart';
import 'mortgage_calculator_screen.dart';
import 'my_publications_screen.dart';
import 'my_visits_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: AppTheme.softGold.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: AppTheme.nightBlue,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Usuario demo',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        Text('Rol mock: ${appState.currentUserRole.label}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _ProfileAction(
            icon: Icons.inventory_2_outlined,
            title: 'Mis publicaciones',
            subtitle: '${appState.myPublications.length} propiedades activas',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const MyPublicationsScreen()),
            ),
          ),
          _ProfileAction(
            icon: Icons.favorite_border,
            title: 'Mis favoritos',
            subtitle: '${appState.favorites.length} propiedades guardadas',
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const FavoritesScreen())),
          ),
          _ProfileAction(
            icon: Icons.event_available_outlined,
            title: 'Mis visitas',
            subtitle: '${appState.myVisits.length} solicitudes mock',
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const MyVisitsScreen())),
          ),
          _ProfileAction(
            icon: Icons.calculate_outlined,
            title: 'Calculadora',
            subtitle: 'Simulador hipotecario mock',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    const MortgageCalculatorScreen(initialPrice: 100000000),
              ),
            ),
          ),
          _ProfileAction(
            icon: Icons.settings_outlined,
            title: 'Configuración',
            subtitle: 'Preferencias mock de ${AppConfig.appName}',
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
          if (appState.canAccessAdvisorPanel)
            _ProfileAction(
              icon: Icons.view_kanban_outlined,
              title: 'Panel Asesor',
              subtitle: 'CRM mock para asesor/admin',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AdvisorPanelScreen()),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.softGold),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
