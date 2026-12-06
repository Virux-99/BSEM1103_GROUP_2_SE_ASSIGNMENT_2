import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';

// FacilitiesScreen lists emergency facilities and their operational departments.
class FacilitiesScreen extends StatelessWidget {
  const FacilitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const facilities = [
      ('Central Police Headquarters', 'Police Department', Icons.local_police),
      ('Central Fire Station', 'Fire Department', Icons.local_fire_department),
      (
        'National Electricity Office',
        'Electricity Department',
        Icons.electrical_services,
      ),
      (
        'Disaster Response Centre',
        'Flood and Disaster Management',
        Icons.flood,
      ),
      (
        'Emergency Medical Unit',
        'Medical Emergency Service',
        Icons.medical_services,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Facilities Management')),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: facilities.map((facility) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(facility.$3)),
              title: Text(facility.$1),
              subtitle: Text(facility.$2),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Active',
                  style: TextStyle(color: Colors.green),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
