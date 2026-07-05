enum TransactionType {
  venta,
  alquiler;

  String get label =>
      this == TransactionType.venta ? 'En venta' : 'En alquiler';
}

enum PropertyType {
  casa,
  apartamento,
  lote,
  local,
  finca;

  String get label {
    switch (this) {
      case PropertyType.casa:
        return 'Casa';
      case PropertyType.apartamento:
        return 'Apartamento';
      case PropertyType.lote:
        return 'Lote';
      case PropertyType.local:
        return 'Local comercial';
      case PropertyType.finca:
        return 'Finca / terreno amplio';
    }
  }
}

enum Currency {
  crc,
  usd;

  String get symbol => this == Currency.crc ? '₡' : r'$';
}

enum ParkingType {
  covered,
  exterior;

  String get label => this == ParkingType.covered ? 'Techado' : 'Exterior';
}

class Property {
  const Property({
    required this.id,
    required this.title,
    required this.transactionType,
    required this.propertyType,
    required this.price,
    required this.currency,
    required this.province,
    required this.location,
    required this.areaLot,
    this.areaConstruction,
    this.bedrooms,
    this.bathrooms,
    this.hasParking = true,
    this.parkingSpaces = 0,
    this.parkingType = ParkingType.exterior,
    required this.isFeatured,
    required this.images,
    required this.description,
    this.badges = const [],
    this.financingAvailable = false,
    this.legalReviewAvailable = true,
    this.zoningUse,
    this.availableServices = const [],
    this.frontageMeters,
    this.allowedCommerce,
    this.petFriendly = false,
    this.acceptedPets = const [],
    this.acceptsChildren = true,
    this.furnished = false,
    this.includesWater = false,
    this.includesInternet = false,
    this.includesElectricity = false,
    this.security24 = false,
    this.condominium = false,
    this.pool = false,
    this.gym = false,
    this.patio = false,
    this.bbqRanch = false,
    this.petPark = false,
    this.lienFree = true,
    this.smartSummary =
        'Opción recomendada por ubicación, características y facilidad de cierre.',
  });

  final String id;
  final String title;
  final TransactionType transactionType;
  final PropertyType propertyType;
  final int price;
  final Currency currency;
  final String province;
  final String location;
  final int areaLot;
  final int? areaConstruction;
  final int? bedrooms;
  final int? bathrooms;
  final bool hasParking;
  final int parkingSpaces;
  final ParkingType parkingType;
  final bool isFeatured;
  final List<String> images;
  final String description;
  final List<String> badges;
  final bool financingAvailable;
  final bool legalReviewAvailable;
  final String? zoningUse;
  final List<String> availableServices;
  final int? frontageMeters;
  final String? allowedCommerce;
  final bool petFriendly;
  final List<String> acceptedPets;
  final bool acceptsChildren;
  final bool furnished;
  final bool includesWater;
  final bool includesInternet;
  final bool includesElectricity;
  final bool security24;
  final bool condominium;
  final bool pool;
  final bool gym;
  final bool patio;
  final bool bbqRanch;
  final bool petPark;
  final bool lienFree;
  final String smartSummary;

  bool get isForSale => transactionType == TransactionType.venta;
  bool get isForRent => transactionType == TransactionType.alquiler;
  bool get isLotOnly =>
      propertyType == PropertyType.lote || propertyType == PropertyType.finca;

  String get parkingLabel {
    if (!hasParking || parkingSpaces == 0) return 'Sin parqueo';
    if (parkingType == ParkingType.covered) return '$parkingSpaces bajo techo';
    return '$parkingSpaces vehículos';
  }

  Set<String> get featureKeys {
    return {
      if (petFriendly) 'pet_friendly',
      if (acceptsChildren) 'children',
      if (hasParking && parkingSpaces > 0) 'parking',
      if (furnished) 'furnished',
      if (includesWater) 'water',
      if (includesInternet) 'internet',
      if (includesElectricity) 'electricity',
      if (security24) 'security',
      if (condominium) 'condominium',
      if (pool) 'pool',
      if (gym) 'gym',
      if (patio) 'patio',
      if (bbqRanch) 'bbq',
      if (petPark) 'pet_park',
    };
  }

  List<String> get characteristicLabels {
    return [
      if (petFriendly && acceptedPets.isNotEmpty)
        ...acceptedPets.map((pet) => _petIcon(pet)),
      if (petFriendly && acceptedPets.isEmpty) '🐶 Pet Friendly',
      if (acceptsChildren) '👶 Niños',
      if (hasParking && parkingSpaces > 0) '🚗 Parqueo x$parkingSpaces',
      if (furnished) '🛋 Amueblado',
      if (includesWater) '💧 Agua incluida',
      if (includesInternet) '🌐 Internet',
      if (includesElectricity) '⚡ Electricidad',
      if (security24) '🔐 Seguridad 24/7',
      if (condominium) '🏘 Condominio',
      if (pool) '🏊 Piscina',
      if (gym) '🏋 Gimnasio',
      if (bbqRanch) '🍖 Rancho BBQ',
      if (patio) '🌳 Patio',
      if (petPark) '🐾 Parque para mascotas',
      if (isForSale && financingAvailable) '🏦 Financiamiento',
      if (isForSale && lienFree) '✅ Gravamen libre',
    ];
  }

  String _petIcon(String pet) {
    final lower = pet.toLowerCase();
    if (lower.contains('gato')) return '🐱 $pet';
    if (lower.contains('grande')) return '🐕 $pet';
    return '🐶 $pet';
  }
}
