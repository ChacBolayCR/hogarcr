import 'package:flutter/material.dart';

class ScheduleVisitScreen extends StatefulWidget {
  const ScheduleVisitScreen({required this.propertyId, super.key});

  final String propertyId;

  @override
  State<ScheduleVisitScreen> createState() => _ScheduleVisitScreenState();
}

class _ScheduleVisitScreenState extends State<ScheduleVisitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agendar visita')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            _RequiredField(label: 'Nombre'),
            const SizedBox(height: 12),
            _RequiredField(
              label: 'Teléfono',
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _dateController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Fecha',
                prefixIcon: Icon(Icons.event),
              ),
              validator: (value) => value == null || value.isEmpty
                  ? 'Seleccioná una fecha'
                  : null,
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  firstDate: now,
                  lastDate: now.add(const Duration(days: 90)),
                  initialDate: now.add(const Duration(days: 2)),
                );
                if (picked != null) {
                  _dateController.text =
                      '${picked.day}/${picked.month}/${picked.year}';
                }
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _timeController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Hora',
                prefixIcon: Icon(Icons.schedule),
              ),
              validator: (value) =>
                  value == null || value.isEmpty ? 'Seleccioná una hora' : null,
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: const TimeOfDay(hour: 10, minute: 0),
                );
                if (picked != null && context.mounted) {
                  _timeController.text = picked.format(context);
                }
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              minLines: 4,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Comentarios',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Solicitud de visita registrada en el demo',
                      ),
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              icon: const Icon(Icons.event_available),
              label: const Text('Enviar solicitud'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RequiredField extends StatelessWidget {
  const _RequiredField({required this.label, this.keyboardType});

  final String label;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(labelText: label),
      validator: (value) =>
          value == null || value.trim().isEmpty ? 'Campo requerido' : null,
    );
  }
}
