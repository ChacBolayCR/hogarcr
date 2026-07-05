import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/property.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/property_card.dart';
import '../widgets/section_header.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final results = appState.filteredProperties;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Buscar propiedades',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _SearchFilters(appState: appState),
          SectionHeader(
            title: 'Resultados',
            subtitle: '${results.length} propiedades segÃºn tus filtros.',
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 760;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: results.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: wide ? 2 : 1,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  mainAxisExtent: wide ? 420 : 450,
                ),
                itemBuilder: (_, index) =>
                    PropertyCard(property: results[index]),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SearchFilters extends StatelessWidget {
  const _SearchFilters({required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.nightBlue,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Marketplace inmobiliario con inteligencia comercial',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              height: 1.12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Venta, alquiler, asesorÃ­a bancaria y respaldo legal en un solo flujo.',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.78)),
          ),
          const SizedBox(height: 16),
          TextField(
            onChanged: appState.updateSearch,
            decoration: const InputDecoration(
              hintText: 'Buscar por zona, tipo o palabra clave',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          _FilterRow<TransactionType?>(
            label: 'Comprar / Alquilar',
            values: const [
              null,
              TransactionType.venta,
              TransactionType.alquiler,
            ],
            selected: appState.transactionFilter,
            labelFor: (value) {
              if (value == TransactionType.venta) return 'Comprar';
              if (value == TransactionType.alquiler) return 'Alquilar';
              return 'Todas';
            },
            onSelected: appState.updateTransaction,
          ),
          _FilterRow<PropertyType?>(
            label: 'Tipo de propiedad',
            values: const [
              null,
              PropertyType.casa,
              PropertyType.apartamento,
              PropertyType.lote,
              PropertyType.local,
              PropertyType.finca,
            ],
            selected: appState.propertyTypeFilter,
            labelFor: (value) => value?.label ?? 'Todos',
            onSelected: appState.updatePropertyType,
          ),
          _FilterRow<String>(
            label: 'Provincia / zona',
            values: const [
              'Todas',
              'Alajuela',
              'Heredia',
              'San JosÃ©',
              'Cartago',
              'Guanacaste',
            ],
            selected: appState.province,
            labelFor: (value) => value,
            onSelected: appState.updateProvince,
          ),
          const SizedBox(height: 8),
          Text(
            'Rango de precio: ${_rangeLabel(appState.priceRange)}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          RangeSlider(
            min: 0,
            max: 250000000,
            divisions: 10,
            activeColor: AppTheme.softGold,
            inactiveColor: Colors.white.withValues(alpha: 0.22),
            values: RangeValues(
              appState.priceRange.start.toDouble(),
              appState.priceRange.end.toDouble(),
            ),
            onChanged: (values) => appState.updatePriceRange(
              RangeValuesInt(values.start.round(), values.end.round()),
            ),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _StepperChip(
                label: 'Habitaciones',
                value: appState.minBedrooms,
                onChanged: appState.updateMinBedrooms,
              ),
              _StepperChip(
                label: 'BaÃ±os',
                value: appState.minBathrooms,
                onChanged: appState.updateMinBathrooms,
              ),
              FilterChip(
                label: const Text('Lotes solamente'),
                selected: appState.lotsOnly,
                onSelected: appState.updateLotsOnly,
              ),
            ],
          ),
          const SizedBox(height: 14),
          _FeatureFilters(appState: appState),
        ],
      ),
    );
  }

  String _rangeLabel(RangeValuesInt range) {
    String compact(int value) =>
        value == 0 ? 'â‚¡0' : 'â‚¡${(value / 1000000).round()}M';
    return '${compact(range.start)} - ${compact(range.end)}';
  }
}

class _FilterRow<T> extends StatelessWidget {
  const _FilterRow({
    required this.label,
    required this.values,
    required this.selected,
    required this.labelFor,
    required this.onSelected,
  });

  final String label;
  final List<T> values;
  final T selected;
  final String Function(T value) labelFor;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: values
                  .map(
                    (value) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(labelFor(value)),
                        selected: selected == value,
                        onSelected: (_) => onSelected(value),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepperChip extends StatelessWidget {
  const _StepperChip({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputChip(
      label: Text('$label: $value+'),
      onPressed: () => onChanged(value >= 5 ? 0 : value + 1),
      avatar: const Icon(Icons.add, size: 18),
    );
  }
}

class _FeatureFilters extends StatelessWidget {
  const _FeatureFilters({required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final rentFeatures = appState.transactionFilter == TransactionType.venta
        ? const <(String, String)>[]
        : const [
            ('pet_friendly', 'Pet Friendly'),
            ('children', 'Acepta niÃƒÂ±os'),
            ('furnished', 'Amueblado'),
            ('water', 'Incluye agua'),
            ('internet', 'Incluye internet'),
            ('electricity', 'Incluye electricidad'),
          ];
    const commonFeatures = [
      ('parking', 'Parqueo'),
      ('security', 'Seguridad 24/7'),
      ('condominium', 'Condominio'),
      ('pool', 'Piscina'),
      ('gym', 'Gimnasio'),
      ('patio', 'Patio'),
      ('bbq', 'Rancho BBQ'),
      ('pet_park', 'Parque para mascotas'),
    ];
    final features = [...rentFeatures, ...commonFeatures];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'CaracterÃƒÂ­sticas',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: features
              .map(
                (feature) => FilterChip(
                  label: Text(feature.$2),
                  selected: appState.selectedFeatureKeys.contains(feature.$1),
                  onSelected: (_) => appState.toggleFeature(feature.$1),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
