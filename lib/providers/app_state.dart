import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../data/mock_leads.dart';
import '../data/mock_properties.dart';
import '../models/assistant_message.dart';
import '../models/lead.dart';
import '../models/property.dart';

class AppState extends ChangeNotifier {
  final List<Property> _properties = [...mockProperties];
  final Set<String> _favoriteIds = {};
  final Set<String> _myPublicationIds = {'cm-006', 'cm-010'};
  final List<AssistantMessage> _messages = [
    AssistantMessage(
      text:
          'Hola, soy el Asistente ${AppConfig.appName}. Puedo ayudarte con familia, bancos, temas legales o propiedades por zona.',
      fromUser: false,
    ),
  ].toList();

  String search = '';
  TransactionType? transactionFilter;
  PropertyType? propertyTypeFilter;
  String province = 'Todas';
  RangeValuesInt priceRange = const RangeValuesInt(0, 250000000);
  int minBedrooms = 0;
  int minBathrooms = 0;
  bool lotsOnly = false;
  final Set<String> selectedFeatureKeys = {};
  UserRole currentUserRole = AppConfig.mockUserRole;

  List<Property> get properties => List.unmodifiable(_properties);
  List<Lead> get leads => mockLeads;
  List<AssistantMessage> get messages => List.unmodifiable(_messages);
  bool get canAccessAdvisorPanel => currentUserRole.canAccessAdvisorPanel;

  List<Property> get featured =>
      filteredProperties.where((property) => property.isFeatured).toList();

  List<Property> get newThisWeek => _properties.take(8).toList(growable: false);

  List<Property> get recommended {
    final source = filteredProperties.where((property) => !property.isFeatured);
    return source.take(8).toList();
  }

  List<Property> get favorites => _properties
      .where((property) => _favoriteIds.contains(property.id))
      .toList(growable: false);

  List<Property> get myPublications => _properties
      .where((property) => _myPublicationIds.contains(property.id))
      .toList(growable: false);

  List<VisitRequest> get myVisits => const [
    VisitRequest(
      propertyTitle: 'Casa familiar con patio en Alajuela',
      date: 'Martes 7 de julio',
      time: '10:00 a.m.',
      status: 'Pendiente de confirmar',
    ),
    VisitRequest(
      propertyTitle: 'Apartamento ejecutivo en Belén',
      date: 'Viernes 10 de julio',
      time: '3:30 p.m.',
      status: 'Confirmada',
    ),
  ];

  List<Property> get filteredProperties {
    final normalizedSearch = search.trim().toLowerCase();
    return _properties.where((property) {
      final matchesSearch =
          normalizedSearch.isEmpty ||
          property.title.toLowerCase().contains(normalizedSearch) ||
          property.location.toLowerCase().contains(normalizedSearch) ||
          property.province.toLowerCase().contains(normalizedSearch) ||
          property.propertyType.label.toLowerCase().contains(normalizedSearch);
      final matchesTransaction =
          transactionFilter == null ||
          property.transactionType == transactionFilter;
      final matchesType =
          propertyTypeFilter == null ||
          property.propertyType == propertyTypeFilter;
      final matchesProvince =
          province == 'Todas' || property.province == province;
      final matchesPrice =
          property.price >= priceRange.start &&
          property.price <= priceRange.end;
      final matchesBedrooms = (property.bedrooms ?? 0) >= minBedrooms;
      final matchesBathrooms = (property.bathrooms ?? 0) >= minBathrooms;
      final matchesLotsOnly = !lotsOnly || property.isLotOnly;
      final matchesFeatures = selectedFeatureKeys.every(
        property.featureKeys.contains,
      );

      return matchesSearch &&
          matchesTransaction &&
          matchesType &&
          matchesProvince &&
          matchesPrice &&
          matchesBedrooms &&
          matchesBathrooms &&
          matchesLotsOnly &&
          matchesFeatures;
    }).toList();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void updateSearch(String value) {
    search = value;
    notifyListeners();
  }

  void updateTransaction(TransactionType? value) {
    transactionFilter = value;
    notifyListeners();
  }

  void updatePropertyType(PropertyType? value) {
    propertyTypeFilter = value;
    notifyListeners();
  }

  void updateProvince(String value) {
    province = value;
    notifyListeners();
  }

  void updatePriceRange(RangeValuesInt value) {
    priceRange = value;
    notifyListeners();
  }

  void updateMinBedrooms(int value) {
    minBedrooms = value;
    notifyListeners();
  }

  void updateMinBathrooms(int value) {
    minBathrooms = value;
    notifyListeners();
  }

  void updateLotsOnly(bool value) {
    lotsOnly = value;
    if (value) propertyTypeFilter = null;
    notifyListeners();
  }

  void updateUserRole(UserRole value) {
    currentUserRole = value;
    notifyListeners();
  }

  String get activeMarketplaceLabel {
    if (lotsOnly) return 'Lotes';
    if (propertyTypeFilter == PropertyType.local) return 'Comerciales';
    if (transactionFilter == TransactionType.venta) return 'Venta';
    if (transactionFilter == TransactionType.alquiler) return 'Alquiler';
    return 'Todo';
  }

  void clearMarketplaceFilters() {
    search = '';
    transactionFilter = null;
    propertyTypeFilter = null;
    province = 'Todas';
    priceRange = const RangeValuesInt(0, 250000000);
    minBedrooms = 0;
    minBathrooms = 0;
    lotsOnly = false;
    selectedFeatureKeys.clear();
    notifyListeners();
  }

  void applyCategory(PropertyType? propertyType, TransactionType? transaction) {
    propertyTypeFilter = propertyType;
    transactionFilter = transaction;
    lotsOnly =
        propertyType == PropertyType.lote || propertyType == PropertyType.finca;
    selectedFeatureKeys.clear();
    notifyListeners();
  }

  void toggleFeature(String key) {
    if (selectedFeatureKeys.contains(key)) {
      selectedFeatureKeys.remove(key);
    } else {
      selectedFeatureKeys.add(key);
    }
    notifyListeners();
  }

  void toggleFavorite(String propertyId) {
    if (_favoriteIds.contains(propertyId)) {
      _favoriteIds.remove(propertyId);
    } else {
      _favoriteIds.add(propertyId);
    }
    notifyListeners();
  }

  void addProperty(Property property) {
    _properties.insert(0, property);
    _myPublicationIds.add(property.id);
    notifyListeners();
  }

  void sendAssistantMessage(String userText) {
    final clean = userText.trim();
    if (clean.isEmpty) return;

    _messages.add(AssistantMessage(text: clean, fromUser: true));
    _messages.add(AssistantMessage(text: _mockReply(clean), fromUser: false));
    notifyListeners();
  }

  String _mockReply(String text) {
    final lower = text.toLowerCase();
    if (lower.contains('familia')) {
      return 'Para una familia, buscaría casas con patio, 3 o más habitaciones y cercanía a escuelas. Te recomiendo revisar Alajuela, Belén, Moravia y Cartago.';
    }
    if (lower.contains('banco') || lower.contains('financiamiento')) {
      return '${AppConfig.appName} puede acompañarte con bancos aliados, preparar un preanálisis y comparar cuota estimada, prima y plazo antes de presentar una oferta.';
    }
    if (lower.contains('legal')) {
      return 'La revisión legal incluye estudio registral, gravámenes, plano, uso de suelo cuando aplica y acompañamiento de abogado hasta el cierre.';
    }
    if (lower.contains('alajuela')) {
      final alajuela = _properties
          .where((property) => property.province == 'Alajuela')
          .map((property) => property.title)
          .take(3)
          .join(', ');
      return 'En Alajuela tenemos opciones como: $alajuela. Puedo ayudarte a priorizarlas por presupuesto o estilo de vida.';
    }
    return 'Con gusto te ayuda un asesor de ${AppConfig.appName}. Contame zona, presupuesto y si buscás comprar o alquilar para darte una recomendación más precisa.';
  }
}

class RangeValuesInt {
  const RangeValuesInt(this.start, this.end);

  final int start;
  final int end;
}

class VisitRequest {
  const VisitRequest({
    required this.propertyTitle,
    required this.date,
    required this.time,
    required this.status,
  });

  final String propertyTitle;
  final String date;
  final String time;
  final String status;
}
