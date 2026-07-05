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
    this.parkingSpaces,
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
  final int? parkingSpaces;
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

  bool get isForSale => transactionType == TransactionType.venta;
  bool get isForRent => transactionType == TransactionType.alquiler;
  bool get isLotOnly =>
      propertyType == PropertyType.lote || propertyType == PropertyType.finca;
}
