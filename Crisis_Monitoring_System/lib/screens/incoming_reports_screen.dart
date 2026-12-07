import 'package:flutter/material.dart';

import '../services/emergency_store.dart';
import '../widgets/app_drawer.dart';
import '../widgets/emergency_card.dart';

// IncomingReportsScreen displays reports that have not yet received a department.
class IncomingReportsScreen extends StatelessWidget {
  const IncomingReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = EmergencyStore.instance.emergencies
        .where((e) => e.department == 'Unassigned')
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Incoming Reports')),
      drawer: const AppDrawer(),
      body: reports.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 64,
                    color: Colors.green,
                  ),
                  SizedBox(height: 12),
                  Text('No unassigned reports'),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: reports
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
