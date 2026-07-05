import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class MyVisitsScreen extends StatelessWidget {
  const MyVisitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final visits = context.watch<AppState>().myVisits;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis visitas')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: visits.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, index) {
          final visit = visits[index];
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.event_available_outlined,
                color: AppTheme.successGreen,
              ),
              title: Text(
                visit.propertyTitle,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text('${visit.date} · ${visit.time}\n${visit.status}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
