import 'package:flutter/material.dart';

import '../config/app_config.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: SwitchListTile(
              value: true,
              onChanged: null,
              title: Text(
                'Alertas de nuevas propiedades',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text('Preferencia mock para el MVP.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.verified_user_outlined),
              title: Text(
                AppConfig.appName,
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text(
                'Base oficial del proyecto. Sin backend real aún.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
