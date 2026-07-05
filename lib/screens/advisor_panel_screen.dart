import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lead.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/formatters.dart';

class AdvisorPanelScreen extends StatelessWidget {
  const AdvisorPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final leads = context.watch<AppState>().leads;
    final statuses = [
      'Nuevo',
      'Interesado',
      'Visita agendada',
      'En trámite bancario',
      'Cierre legal',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Panel Asesor')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'CRM mock de leads',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Seguimiento comercial, financiero y legal en una vista interna.',
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 500,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: statuses.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, index) {
                final status = statuses[index];
                final laneLeads = leads
                    .where((lead) => lead.status == status)
                    .toList();
                return SizedBox(
                  width: 280,
                  child: _KanbanLane(status: status, leads: laneLeads),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _KanbanLane extends StatelessWidget {
  const _KanbanLane({required this.status, required this.leads});

  final String status;
  final List<Lead> leads;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            status,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: leads.map((lead) => _LeadCard(lead: lead)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeadCard extends StatelessWidget {
  const _LeadCard({required this.lead});

  final Lead lead;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF7F8FB),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(
          lead.name,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        subtitle: Text('Presupuesto ${formatCrc(lead.budget)}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => _LeadDetailSheet(lead: lead),
        ),
      ),
    );
  }
}

class _LeadDetailSheet extends StatelessWidget {
  const _LeadDetailSheet({required this.lead});

  final Lead lead;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      maxChildSize: 0.92,
      builder: (_, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            lead.name,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text('Teléfono: ${lead.phone}'),
          Text('Presupuesto: ${formatCrc(lead.budget)}'),
          Text(
            'Estado: ${lead.status}',
            style: const TextStyle(
              color: AppTheme.successGreen,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          _DetailBlock(title: 'Preferencias', body: lead.preferences),
          _DetailBlock(
            title: 'Propiedades favoritas',
            body: lead.favoritePropertyIds.join(', '),
          ),
          _DetailBlock(title: 'Historial', body: lead.history.join('\n')),
          _DetailBlock(
            title: 'Próxima acción recomendada',
            body: lead.nextAction,
          ),
        ],
      ),
    );
  }
}

class _DetailBlock extends StatelessWidget {
  const _DetailBlock({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(body),
        ],
      ),
    );
  }
}
