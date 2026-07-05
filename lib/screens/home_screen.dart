import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/app_config.dart';
import '../models/property.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/property_card.dart';
import 'assistant_screen.dart';
import 'mortgage_calculator_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.onNavigate, super.key});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hola 👋',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '¿Qué estás buscando hoy?',
                        style: TextStyle(fontSize: 17, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Perfil',
                  onPressed: () => onNavigate(4),
                  icon: const Icon(Icons.person_outline),
                ),
              ],
            ),
            const SizedBox(height: 20),
            InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => onNavigate(1),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppTheme.nightBlue),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Buscar por zona, precio o tipo de propiedad',
                        style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Icon(Icons.tune, color: AppTheme.softGold),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.82,
              children: [
                _CategoryTile(
                  emoji: '🏠',
                  label: 'Comprar',
                  onTap: () {
                    context.read<AppState>().applyCategory(
                      null,
                      TransactionType.venta,
                    );
                    onNavigate(1);
                  },
                ),
                _CategoryTile(
                  emoji: '🔑',
                  label: 'Alquilar',
                  onTap: () {
                    context.read<AppState>().applyCategory(
                      null,
                      TransactionType.alquiler,
                    );
                    onNavigate(1);
                  },
                ),
                _CategoryTile(
                  emoji: '🌳',
                  label: 'Lotes',
                  onTap: () {
                    context.read<AppState>().applyCategory(
                      PropertyType.lote,
                      TransactionType.venta,
                    );
                    onNavigate(1);
                  },
                ),
                _CategoryTile(
                  emoji: '🏢',
                  label: 'Comerciales',
                  onTap: () {
                    context.read<AppState>().applyCategory(
                      PropertyType.local,
                      null,
                    );
                    onNavigate(1);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            _QuickTools(onNavigate: onNavigate),
            _PropertyCarousel(
              title: 'Nuevas esta semana',
              properties: appState.newThisWeek,
            ),
            _PropertyCarousel(
              title: 'Destacadas',
              properties: appState.featured,
            ),
            _PropertyCarousel(
              title: 'Recomendadas para ti',
              properties: appState.recommended.isEmpty
                  ? appState.properties.take(8).toList()
                  : appState.recommended,
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.emoji,
    required this.label,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.12),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 25)),
              const SizedBox(height: 7),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTools extends StatelessWidget {
  const _QuickTools({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _ToolPill(
            icon: Icons.add_business_outlined,
            label: 'Publicar propiedad',
            onTap: () => onNavigate(2),
          ),
          _ToolPill(
            icon: Icons.calculate_outlined,
            label: 'Calculadora',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    const MortgageCalculatorScreen(initialPrice: 100000000),
              ),
            ),
          ),
          _ToolPill(
            icon: Icons.smart_toy_outlined,
            label: 'Asistente IA',
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const AssistantScreen())),
          ),
          _ToolPill(
            icon: Icons.favorite_border,
            label: 'Favoritos',
            onTap: () => onNavigate(3),
          ),
        ],
      ),
    );
  }
}

class _ToolPill extends StatelessWidget {
  const _ToolPill({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ActionChip(
        avatar: Icon(icon, size: 18, color: AppTheme.nightBlue),
        label: Text(label),
        onPressed: onTap,
      ),
    );
  }
}

class _PropertyCarousel extends StatelessWidget {
  const _PropertyCarousel({required this.title, required this.properties});

  final String title;
  final List<Property> properties;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
              Text(
                AppConfig.appName,
                style: const TextStyle(color: Colors.black45),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 548,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: properties.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, index) => SizedBox(
                width: 292,
                child: PropertyCard(property: properties[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
