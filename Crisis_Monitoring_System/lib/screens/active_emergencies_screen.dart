import 'package:flutter/material.dart';

import '../services/emergency_store.dart';
import '../widgets/app_drawer.dart';
import '../widgets/emergency_card.dart';

// ActiveEmergenciesScreen shows reports that are assigned or currently being handled.
class ActiveEmergenciesScreen extends StatelessWidget {
  const ActiveEmergenciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final active = EmergencyStore.instance.emergencies
        .where((e) => e.status == 'Assigned' || e.status == 'In Progress')
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Active Emergencies')),
      drawer: const AppDrawer(),
      body: active.isEmpty
          ? const Center(child: Text('No active emergencies'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: active
                  .map(
                    (e) => EmergencyCard(
                      emergency: e,
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: e,
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
