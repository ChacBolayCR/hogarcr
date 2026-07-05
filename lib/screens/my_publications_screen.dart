import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/property_card.dart';

class MyPublicationsScreen extends StatelessWidget {
  const MyPublicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final publications = context.watch<AppState>().myPublications;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis publicaciones')),
      body: publications.isEmpty
          ? const EmptyState(
              icon: Icons.inventory_2_outlined,
              title: 'Sin publicaciones',
              message: 'Cuando publiques una propiedad aparecerá aquí.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: publications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) =>
                  PropertyCard(property: publications[index], horizontal: true),
            ),
    );
  }
}
