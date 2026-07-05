import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/property.dart';
import '../providers/app_state.dart';
import '../screens/property_detail_screen.dart';
import '../theme/app_theme.dart';
import 'badge_chip.dart';
import 'formatters.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({
    required this.property,
    super.key,
    this.horizontal = false,
  });

  final Property property;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isFavorite = appState.isFavorite(property.id);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => PropertyDetailScreen(propertyId: property.id),
          ),
        ),
        child: horizontal
            ? Row(
                children: [
                  SizedBox(width: 136, height: 176, child: _Image(property)),
                  Expanded(child: _Body(property, isFavorite: isFavorite)),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 170,
                    width: double.infinity,
                    child: _Image(property),
                  ),
                  _Body(property, isFavorite: isFavorite),
                ],
              ),
      ),
    );
  }
}

class _Image extends StatelessWidget {
  const _Image(this.property);

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Hero(
          tag: 'property-image-${property.id}',
          child: Image.network(
            property.images.first,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: AppTheme.deepBlue,
              child: const Icon(
                Icons.home_work_rounded,
                color: Colors.white,
                size: 48,
              ),
            ),
          ),
        ),
        Positioned(
          left: 12,
          top: 12,
          child: BadgeChip(property.transactionType.label, compact: true),
        ),
      ],
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.property, {required this.isFavorite});

  final Property property;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  formatListingPrice(property),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.nightBlue,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Guardar favorito',
                onPressed: () =>
                    context.read<AppState>().toggleFavorite(property.id),
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                color: isFavorite ? Colors.redAccent : AppTheme.nightBlue,
              ),
            ],
          ),
          Text(
            property.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              BadgeChip(property.propertyType.label, compact: true),
              if (property.badges.isNotEmpty)
                BadgeChip(property.badges.first, compact: true),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 17),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  property.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(spacing: 10, runSpacing: 8, children: _specs()),
        ],
      ),
    );
  }

  List<Widget> _specs() {
    if (property.isLotOnly) {
      return [
        _Spec(icon: Icons.terrain_outlined, value: '${property.areaLot} m²'),
        if (property.frontageMeters != null)
          _Spec(
            icon: Icons.straighten,
            value: '${property.frontageMeters} m frente',
          ),
        _Spec(
          icon: Icons.map_outlined,
          value: property.zoningUse ?? 'Uso mixto',
        ),
      ];
    }
    if (property.propertyType == PropertyType.local) {
      return [
        _Spec(
          icon: Icons.square_foot,
          value: '${property.areaConstruction ?? property.areaLot} m²',
        ),
        if (property.hasParking && property.parkingSpaces > 0)
          _Spec(
            icon: Icons.local_parking_outlined,
            value: property.parkingLabel,
          ),
        _Spec(icon: Icons.storefront_outlined, value: 'Comercial'),
      ];
    }
    if (property.isForRent) {
      return [
        if (property.petFriendly)
          _Spec(
            icon: Icons.pets_outlined,
            value: property.acceptedPets.isEmpty
                ? 'Pet Friendly'
                : property.acceptedPets.take(2).join(', '),
          ),
        _Spec(
          icon: Icons.child_care_outlined,
          value: property.acceptsChildren ? 'NiÃ±os: sÃ­' : 'Sin niÃ±os',
        ),
        if (property.hasParking && property.parkingSpaces > 0)
          _Spec(
            icon: Icons.directions_car_outlined,
            value: property.parkingLabel,
          ),
        if (property.furnished)
          const _Spec(icon: Icons.chair_outlined, value: 'Amueblado'),
        if (property.includesWater ||
            property.includesInternet ||
            property.includesElectricity)
          const _Spec(icon: Icons.water_drop_outlined, value: 'Servicios'),
      ];
    }
    return [
      _Spec(icon: Icons.bed_outlined, value: '${property.bedrooms ?? 0} hab'),
      _Spec(
        icon: Icons.bathtub_outlined,
        value: '${property.bathrooms ?? 0} baños',
      ),
      _Spec(
        icon: Icons.square_foot,
        value: '${property.areaConstruction ?? property.areaLot} m²',
      ),
    ];
  }
}

class _Spec extends StatelessWidget {
  const _Spec({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: AppTheme.deepBlue),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
