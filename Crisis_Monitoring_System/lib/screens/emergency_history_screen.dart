import 'package:flutter/material.dart';

import '../services/emergency_store.dart';
import '../widgets/app_drawer.dart';
import '../widgets/emergency_card.dart';

// EmergencyHistoryScreen lists resolved and cancelled emergency reports.
class EmergencyHistoryScreen extends StatelessWidget {
  const EmergencyHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = EmergencyStore.instance.emergencies
        .where((e) => e.status == 'Resolved' || e.status == 'Cancelled')
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency History')),
      drawer: const AppDrawer(),
      body: history.isEmpty
          ? const Center(child: Text('No completed emergencies'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: history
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
