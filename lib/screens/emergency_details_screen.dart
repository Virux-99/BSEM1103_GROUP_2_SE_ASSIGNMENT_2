import 'package:flutter/material.dart';

import '../models/emergency.dart';

// EmergencyDetailsScreen shows complete information passed from a report card.
class EmergencyDetailsScreen extends StatelessWidget {
  const EmergencyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emergency = ModalRoute.of(context)?.settings.arguments as Emergency?;
    if (emergency == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Emergency Details')),
        body: const Center(child: Text('Emergency report not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(emergency.id)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emergency.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Chip(label: Text(emergency.status)),
                  const SizedBox(height: 10),
                  Text(emergency.description),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          _detail(Icons.person, 'Caller', emergency.callerName),
          _detail(Icons.phone, 'Phone', emergency.phone),
          _detail(Icons.location_on, 'Location', emergency.location),
          _detail(Icons.category, 'Emergency type', emergency.type),
          _detail(Icons.apartment, 'Department', emergency.department),
          const SizedBox(height: 20),
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, '/assign', arguments: emergency),
              icon: const Icon(Icons.assignment_ind),
              label: const Text('ASSIGN DEPARTMENT'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(IconData icon, String label, String value) => Card(
    child: ListTile(
      leading: Icon(icon, color: Colors.red),
      title: Text(label),
      subtitle: Text(value),
    ),
  );
}
