import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';

// ProfileScreen provides agent account information and a logout option.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agent Profile')),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 52,
              backgroundColor: Colors.red,
              child: Icon(Icons.person, size: 58, color: Colors.white),
            ),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              'Yusuf Balla Keita',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text(
              'Emergency Response Agent',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 24),
          const Card(
            child: ListTile(
              leading: Icon(Icons.email),
              title: Text('Email'),
              subtitle: Text('agent@crisis.gov'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.badge),
              title: Text('Agent ID'),
              subtitle: Text('CM-2026-001'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.location_city),
              title: Text('Facility'),
              subtitle: Text('Central Emergency Facility'),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (_) => false,
            ),
            icon: const Icon(Icons.logout),
            label: const Text('LOGOUT'),
          ),
        ],
      ),
    );
  }
}
