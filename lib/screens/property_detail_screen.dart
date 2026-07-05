import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/app_config.dart';
import '../models/property.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/badge_chip.dart';
import '../widgets/formatters.dart';
import '../widgets/mock_map.dart';
import 'mortgage_calculator_screen.dart';
import 'schedule_visit_screen.dart';

class PropertyDetailScreen extends StatefulWidget {
  const PropertyDetailScreen({required this.propertyId, super.key});

  final String propertyId;

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  final _pageController = PageController();
  int _imageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final property = appState.properties.firstWhere(
      (item) => item.id == widget.propertyId,
    );

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _ImageCarousel(
            controller: _pageController,
            property: property,
            currentIndex: _imageIndex,
            onChanged: (value) => setState(() => _imageIndex = value),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    BadgeChip(property.transactionType.label),
                    BadgeChip(property.propertyType.label),
                    ...property.badges.map((badge) => BadgeChip(badge)),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  formatListingPrice(property),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppTheme.nightBlue,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  property.smartSummary,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.black.withValues(alpha: 0.68),
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  property.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 18),
                    const SizedBox(width: 5),
                    Expanded(child: Text(property.location)),
                  ],
                ),
                const SizedBox(height: 18),
                _ActionButtons(property: property),
                const SizedBox(height: 20),
                Text(
                  property.description,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(height: 1.45),
                ),
                const SizedBox(height: 22),
                _SpecGrid(property: property),
                const SizedBox(height: 18),
                _CharacteristicChips(property: property),
                const SizedBox(height: 18),
                if (property.isForRent) _RentEstimate(property: property),
                if (property.isLotOnly) _LotInfo(property: property),
                const SizedBox(height: 22),
                Text(
                  'Ventaja ${AppConfig.appName}',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 10),
                const _ValueItem(
                  Icons.gavel_outlined,
                  'Asesoría legal incluida',
                ),
                const _ValueItem(
                  Icons.account_balance_outlined,
                  'Contacto con bancos aliados',
                ),
                const _ValueItem(
                  Icons.handshake_outlined,
                  'Acompañamiento hasta el cierre',
                ),
                const SizedBox(height: 20),
                MockMap(label: property.location),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageCarousel extends StatelessWidget {
  const _ImageCarousel({
    required this.controller,
    required this.property,
    required this.currentIndex,
    required this.onChanged,
  });

  final PageController controller;
  final Property property;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;
    final height = MediaQuery.sizeOf(context).height * 0.45;
    final isFavorite = context.watch<AppState>().isFavorite(property.id);

    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: controller,
            onPageChanged: onChanged,
            itemCount: property.images.length,
            itemBuilder: (_, index) {
              final image = Image.network(
                property.images[index],
                key: ValueKey(property.images[index]),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppTheme.deepBlue,
                  child: const Icon(
                    Icons.home_work_rounded,
                    color: Colors.white,
                    size: 58,
                  ),
                ),
              );
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: index == 0
                    ? Hero(tag: 'property-image-${property.id}', child: image)
                    : image,
              );
            },
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.42),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.35),
                ],
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            top: topPadding + 8,
            child: Row(
              children: [
                _CircleButton(
                  icon: Icons.arrow_back,
                  tooltip: 'Volver',
                  onTap: () => Navigator.of(context).pop(),
                ),
                const Spacer(),
                _CircleButton(
                  icon: Icons.share_outlined,
                  tooltip: 'Compartir',
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Compartiendo ${property.title}')),
                  ),
                ),
                const SizedBox(width: 8),
                _CircleButton(
                  icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                  tooltip: 'Guardar favorito',
                  color: isFavorite ? Colors.redAccent : AppTheme.nightBlue,
                  onTap: () =>
                      context.read<AppState>().toggleFavorite(property.id),
                ),
              ],
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 18,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${currentIndex + 1} / ${property.images.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  children: List.generate(
                    property.images.length.clamp(0, 8),
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: index == currentIndex ? 18 : 7,
                      height: 7,
                      margin: const EdgeInsets.only(left: 5),
                      decoration: BoxDecoration(
                        color: index == currentIndex
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.color = AppTheme.nightBlue,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        icon: Icon(icon),
        color: color,
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        FilledButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('WhatsApp mock abierto para el demo')),
          ),
          icon: const Icon(Icons.chat_outlined),
          label: const Text('WhatsApp'),
        ),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ScheduleVisitScreen(propertyId: property.id),
            ),
          ),
          icon: const Icon(Icons.event_available_outlined),
          label: const Text('Agendar visita'),
        ),
        if (property.isForSale)
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    MortgageCalculatorScreen(initialPrice: property.price),
              ),
            ),
            icon: const Icon(Icons.calculate_outlined),
            label: const Text('Calcular cuota'),
          ),
      ],
    );
  }
}

class _SpecGrid extends StatelessWidget {
  const _SpecGrid({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    final specs = <(IconData, String, String)>[
      (Icons.terrain_outlined, 'Área terreno', '${property.areaLot} m²'),
      if (property.areaConstruction != null)
        (Icons.square_foot, 'Construcción', '${property.areaConstruction} m²'),
      if (property.bedrooms != null)
        (Icons.bed_outlined, 'Habitaciones', '${property.bedrooms}'),
      if (property.bathrooms != null)
        (Icons.bathtub_outlined, 'Baños', '${property.bathrooms}'),
      if (property.hasParking && property.parkingSpaces > 0)
        (Icons.garage_outlined, 'Parqueos', property.parkingLabel),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: specs.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 170,
        mainAxisExtent: 112,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (_, index) {
        final spec = specs[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(spec.$1, color: AppTheme.softGold),
              const Spacer(),
              Text(
                spec.$3,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
              Text(spec.$2),
            ],
          ),
        );
      },
    );
  }
}

class _CharacteristicChips extends StatelessWidget {
  const _CharacteristicChips({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    if (property.characteristicLabels.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CaracterÃ­sticas',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: property.characteristicLabels
              .map(
                (label) => Chip(
                  label: Text(label),
                  backgroundColor: AppTheme.deepBlue.withValues(alpha: 0.08),
                  side: BorderSide(
                    color: AppTheme.deepBlue.withValues(alpha: 0.14),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _RentEstimate extends StatelessWidget {
  const _RentEstimate({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    final deposit = property.price;
    final firstMonth = property.price;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Estimado para entrar',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text('Depósito: ${formatMoney(deposit, property.currency)}'),
            Text('Primer mes: ${formatMoney(firstMonth, property.currency)}'),
            const SizedBox(height: 8),
            Text(
              'Total aproximado: ${formatMoney(deposit + firstMonth, property.currency)}',
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }
}

class _LotInfo extends StatelessWidget {
  const _LotInfo({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Información de lote / terreno',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text('Área total: ${property.areaLot} m²'),
            Text(
              'Uso de suelo mock: ${property.zoningUse ?? 'Pendiente de validar'}',
            ),
            Text(
              'Servicios: ${property.availableServices.isEmpty ? 'Por confirmar' : property.availableServices.join(', ')}',
            ),
            if (property.frontageMeters != null)
              Text('Frente: ${property.frontageMeters} m'),
          ],
        ),
      ),
    );
  }
}

class _ValueItem extends StatelessWidget {
  const _ValueItem(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.successGreen),
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.w800)),
        trailing: const Icon(Icons.check_circle, color: AppTheme.successGreen),
      ),
    );
  }
}
