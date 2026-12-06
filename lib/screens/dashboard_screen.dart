import 'package:flutter/material.dart';

import '../services/emergency_store.dart';
import '../widgets/app_drawer.dart';

// DashboardScreen summarizes emergencies and provides the main navigation area.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emergencies = EmergencyStore.instance.emergencies;
    final counts = {
      'Pending': emergencies.where((e) => e.status == 'Pending').length,
      'In Progress': emergencies.where((e) => e.status == 'In Progress').length,
      'Resolved': emergencies.where((e) => e.status == 'Resolved').length,
      'Cancelled': emergencies.where((e) => e.status == 'Cancelled').length,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Dashboard')),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Welcome, Agent Yusuf',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Monitor and respond to active reports',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 18),
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width > 600 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.35,
            children: [
              _countCard(
                context,
                'Pending',
                counts['Pending']!,
                Icons.pending_actions,
                Colors.orange,
              ),
              _countCard(
                context,
                'In Progress',
                counts['In Progress']!,
                Icons.sync,
                Colors.blue,
              ),
              _countCard(
                context,
                'Resolved',
                counts['Resolved']!,
                Icons.check_circle,
                Colors.green,
              ),
              _countCard(
                context,
                'Cancelled',
                counts['Cancelled']!,
                Icons.cancel,
                Colors.grey,
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Emergency Management',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _menu(
            context,
            Icons.add_alert,
            'Create Emergency Report',
            'Register a new incident',
            '/create',
          ),
          _menu(
            context,
            Icons.inbox,
            'Incoming Reports',
            'Review unassigned reports',
            '/incoming',
          ),
          _menu(
            context,
            Icons.emergency_share,
            'Active Emergencies',
            'Track assigned operations',
            '/active',
          ),
          _menu(
            context,
            Icons.history,
            'Emergency History',
            'View completed reports',
            '/history',
          ),
          _menu(
            context,
            Icons.map,
            'Reports Map',
            'View report locations and numbers',
            '/map',
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(icon: Icon(Icons.inbox), label: 'Reports'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onDestinationSelected: (index) => [
          () => Navigator.pushReplacementNamed(context, '/dashboard'),
          () => Navigator.pushReplacementNamed(context, '/incoming'),
          () => Navigator.pushReplacementNamed(context, '/history'),
          () => Navigator.pushReplacementNamed(context, '/profile'),
        ][index](),
      ),
    );
  }

  Widget _countCard(
    BuildContext context,
    String title,
    int count,
    IconData icon,
    Color color,
  ) => Card(
    elevation: 1,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 5),
          Text(
            '$count',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(title, textAlign: TextAlign.center),
        ],
      ),
    ),
  );

  Widget _menu(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    String route,
  ) => Card(
    child: ListTile(
      leading: Icon(icon, color: Colors.red),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () => Navigator.pushNamed(context, route),
    ),
  );
}
