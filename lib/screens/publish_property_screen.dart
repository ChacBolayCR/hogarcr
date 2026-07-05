import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/property.dart';
import '../providers/app_state.dart';

class PublishPropertyScreen extends StatefulWidget {
  const PublishPropertyScreen({super.key});

  @override
  State<PublishPropertyScreen> createState() => _PublishPropertyScreenState();
}

class _PublishPropertyScreenState extends State<PublishPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController(text: '95000000');
  final _location = TextEditingController();
  final _bedrooms = TextEditingController(text: '3');
  final _bathrooms = TextEditingController(text: '2');
  final _parking = TextEditingController(text: '2');
  final _areaLot = TextEditingController(text: '250');
  final _areaConstruction = TextEditingController(text: '160');
  final _frontage = TextEditingController(text: '18');
  final _zoningUse = TextEditingController(text: 'Residencial');
  final _services = TextEditingController(text: 'Agua, electricidad, internet');
  final _allowedCommerce = TextEditingController(
    text: 'Servicios profesionales',
  );
  final _description = TextEditingController();

  TransactionType _transactionType = TransactionType.venta;
  PropertyType _propertyType = PropertyType.casa;
  Currency _currency = Currency.crc;
  ParkingType _parkingType = ParkingType.exterior;
  String _province = 'Alajuela';
  bool _acceptsPets = false;
  bool _acceptsChildren = true;
  bool _furnished = false;
  bool _includesWater = false;
  bool _includesInternet = false;
  bool _includesElectricity = false;
  final Set<String> _acceptedPets = {};
  final Set<String> _selectedPhotos = {
    'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=1200&q=80',
  };

  final _photos = const [
    'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=1200&q=80',
    'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=80',
    'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=1200&q=80',
    'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1200&q=80',
  ];

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _location.dispose();
    _bedrooms.dispose();
    _bathrooms.dispose();
    _parking.dispose();
    _areaLot.dispose();
    _areaConstruction.dispose();
    _frontage.dispose();
    _zoningUse.dispose();
    _services.dispose();
    _allowedCommerce.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHomeLike =
        _propertyType == PropertyType.casa ||
        _propertyType == PropertyType.apartamento;
    final isLand =
        _propertyType == PropertyType.lote ||
        _propertyType == PropertyType.finca;
    final isLocal = _propertyType == PropertyType.local;

    return Scaffold(
      appBar: AppBar(title: const Text('Publicar propiedad')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Publicá tu propiedad',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            const Text(
              'Un usuario puede buscar hoy y publicar mañana. En este MVP se guarda localmente.',
            ),
            const SizedBox(height: 18),
            const Text(
              '¿Qué desea publicar?',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
            ),
            const SizedBox(height: 10),
            SegmentedButton<TransactionType>(
              segments: const [
                ButtonSegment(
                  value: TransactionType.venta,
                  label: Text('Venta'),
                  icon: Icon(Icons.sell_outlined),
                ),
                ButtonSegment(
                  value: TransactionType.alquiler,
                  label: Text('Alquiler'),
                  icon: Icon(Icons.key_outlined),
                ),
              ],
              selected: {_transactionType},
              onSelectionChanged: (value) =>
                  setState(() => _transactionType = value.first),
            ),
            const SizedBox(height: 12),
            _Dropdown<PropertyType>(
              label: 'Tipo de propiedad',
              value: _propertyType,
              values: PropertyType.values,
              labelFor: (value) => value.label,
              onChanged: (value) => setState(() => _propertyType = value),
            ),
            _TextInput(controller: _title, label: 'Título'),
            Row(
              children: [
                Expanded(
                  child: _TextInput(
                    controller: _price,
                    label: _transactionType == TransactionType.alquiler
                        ? 'Precio mensual'
                        : 'Precio de venta',
                    type: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 112,
                  child: _Dropdown<Currency>(
                    label: 'Moneda',
                    value: _currency,
                    values: Currency.values,
                    labelFor: (value) => value.symbol,
                    onChanged: (value) => setState(() => _currency = value),
                  ),
                ),
              ],
            ),
            _Dropdown<String>(
              label: 'Provincia',
              value: _province,
              values: const [
                'Alajuela',
                'Heredia',
                'San José',
                'Cartago',
                'Guanacaste',
              ],
              labelFor: (value) => value,
              onChanged: (value) => setState(() => _province = value),
            ),
            _TextInput(controller: _location, label: 'Ubicación / zona'),
            if (isHomeLike) ...[
              Row(
                children: [
                  Expanded(
                    child: _TextInput(
                      controller: _bedrooms,
                      label: 'Habitaciones',
                      type: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _TextInput(
                      controller: _bathrooms,
                      label: 'Baños',
                      type: TextInputType.number,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _TextInput(
                      controller: _parking,
                      label: 'Parqueos',
                      type: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _TextInput(
                      controller: _areaConstruction,
                      label: 'Construcción m²',
                      type: TextInputType.number,
                    ),
                  ),
                ],
              ),
              _TextInput(
                controller: _areaLot,
                label: 'Área de lote m²',
                type: TextInputType.number,
              ),
            ],
            if (isLand) ...[
              _TextInput(
                controller: _areaLot,
                label: 'Área total m²',
                type: TextInputType.number,
              ),
              _TextInput(
                controller: _frontage,
                label: 'Frente en metros',
                type: TextInputType.number,
              ),
              _TextInput(controller: _zoningUse, label: 'Uso de suelo mock'),
              _TextInput(controller: _services, label: 'Servicios disponibles'),
            ],
            if (isLocal) ...[
              _TextInput(
                controller: _areaConstruction,
                label: 'Área del local m²',
                type: TextInputType.number,
              ),
              _TextInput(
                controller: _parking,
                label: 'Parqueos',
                type: TextInputType.number,
              ),
              _TextInput(
                controller: _allowedCommerce,
                label: 'Tipo de comercio permitido',
              ),
            ],
            if (!isLand)
              _Dropdown<ParkingType>(
                label: 'Tipo de parqueo',
                value: _parkingType,
                values: ParkingType.values,
                labelFor: (value) => value.label,
                onChanged: (value) => setState(() => _parkingType = value),
              ),
            const Text(
              'Condiciones de uso',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Acepta niÃ±os'),
              value: _acceptsChildren,
              onChanged: (value) => setState(() => _acceptsChildren = value),
            ),
            if (_transactionType == TransactionType.alquiler) ...[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Acepta mascotas'),
                value: _acceptsPets,
                onChanged: (value) => setState(() {
                  _acceptsPets = value;
                  if (!value) _acceptedPets.clear();
                }),
              ),
              if (_acceptsPets)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      const [
                            'Perros pequeÃ±os',
                            'Perros grandes',
                            'Gatos',
                            'Otras mascotas',
                          ]
                          .map(
                            (pet) => FilterChip(
                              label: Text(pet),
                              selected: _acceptedPets.contains(pet),
                              onSelected: (_) => setState(() {
                                if (_acceptedPets.contains(pet)) {
                                  _acceptedPets.remove(pet);
                                } else {
                                  _acceptedPets.add(pet);
                                }
                              }),
                            ),
                          )
                          .toList(),
                ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Amueblado'),
                value: _furnished,
                onChanged: (value) => setState(() => _furnished = value),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilterChip(
                    label: const Text('Incluye agua'),
                    selected: _includesWater,
                    onSelected: (value) =>
                        setState(() => _includesWater = value),
                  ),
                  FilterChip(
                    label: const Text('Incluye internet'),
                    selected: _includesInternet,
                    onSelected: (value) =>
                        setState(() => _includesInternet = value),
                  ),
                  FilterChip(
                    label: const Text('Incluye electricidad'),
                    selected: _includesElectricity,
                    onSelected: (value) =>
                        setState(() => _includesElectricity = value),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            _TextInput(
              controller: _description,
              label: 'Descripción',
              maxLines: 4,
            ),
            const SizedBox(height: 8),
            const Text(
              'Fotos mock seleccionables',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _photos.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 120,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemBuilder: (_, index) {
                final photo = _photos[index];
                final selected = _selectedPhotos.contains(photo);
                return InkWell(
                  onTap: () => setState(() {
                    if (selected && _selectedPhotos.length > 1) {
                      _selectedPhotos.remove(photo);
                    } else {
                      _selectedPhotos.add(photo);
                    }
                  }),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.network(photo, fit: BoxFit.cover),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Icon(
                          selected
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Guardar propiedad mock'),
            ),
          ],
        ),
      ),
    );
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final isLand =
        _propertyType == PropertyType.lote ||
        _propertyType == PropertyType.finca;
    final isLocal = _propertyType == PropertyType.local;
    final parkingSpaces = isLand ? 0 : int.tryParse(_parking.text.trim()) ?? 0;
    final property = Property(
      id: 'local-${DateTime.now().millisecondsSinceEpoch}',
      title: _title.text.trim(),
      transactionType: _transactionType,
      propertyType: _propertyType,
      price: int.tryParse(_price.text.trim()) ?? 0,
      currency: _currency,
      province: _province,
      location: _location.text.trim(),
      areaLot: int.tryParse(_areaLot.text.trim()) ?? 0,
      areaConstruction: isLand
          ? null
          : int.tryParse(_areaConstruction.text.trim()) ?? 0,
      bedrooms: isLand || isLocal ? null : int.tryParse(_bedrooms.text.trim()),
      bathrooms: isLand ? null : int.tryParse(_bathrooms.text.trim()),
      hasParking: parkingSpaces > 0,
      parkingSpaces: parkingSpaces,
      parkingType: _parkingType,
      isFeatured: true,
      images: _selectedPhotos.toList(),
      description: _description.text.trim(),
      badges: ['Nueva', _transactionType.label],
      financingAvailable: _transactionType == TransactionType.venta,
      zoningUse: isLand ? _zoningUse.text.trim() : null,
      availableServices: isLand
          ? _services.text
                .split(',')
                .map((item) => item.trim())
                .where((item) => item.isNotEmpty)
                .toList()
          : const [],
      frontageMeters: isLand ? int.tryParse(_frontage.text.trim()) : null,
      allowedCommerce: isLocal ? _allowedCommerce.text.trim() : null,
      petFriendly: _transactionType == TransactionType.alquiler && _acceptsPets,
      acceptedPets: _transactionType == TransactionType.alquiler
          ? _acceptedPets.toList()
          : const [],
      acceptsChildren: _acceptsChildren,
      furnished: _transactionType == TransactionType.alquiler && _furnished,
      includesWater:
          _transactionType == TransactionType.alquiler && _includesWater,
      includesInternet:
          _transactionType == TransactionType.alquiler && _includesInternet,
      includesElectricity:
          _transactionType == TransactionType.alquiler && _includesElectricity,
      smartSummary: _transactionType == TransactionType.alquiler
          ? 'OpciÃ³n de alquiler con condiciones claras para mascotas, niÃ±os y parqueo segÃºn la publicaciÃ³n.'
          : 'OpciÃ³n de compra con financiamiento mock y revisiÃ³n legal disponible para avanzar con seguridad.',
    );

    context.read<AppState>().addProperty(property);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Propiedad agregada localmente al marketplace'),
      ),
    );
    _formKey.currentState?.reset();
    _title.clear();
    _description.clear();
    _location.clear();
  }
}

class _TextInput extends StatelessWidget {
  const _TextInput({
    required this.controller,
    required this.label,
    this.type,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final TextInputType? type;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label),
        validator: (value) =>
            value == null || value.trim().isEmpty ? 'Campo requerido' : null,
      ),
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  const _Dropdown({
    required this.label,
    required this.value,
    required this.values,
    required this.labelFor,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> values;
  final String Function(T value) labelFor;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<T>(
        value: value,
        decoration: InputDecoration(labelText: label),
        items: values
            .map(
              (item) =>
                  DropdownMenuItem<T>(value: item, child: Text(labelFor(item))),
            )
            .toList(),
        onChanged: (value) {
          if (value != null) onChanged(value);
        },
      ),
    );
  }
}
