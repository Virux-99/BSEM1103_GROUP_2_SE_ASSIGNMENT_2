import 'package:flutter/material.dart';

// AppDrawer: provides quick navigation to the application's main areas.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFFB71C1C)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.emergency, color: Colors.white, size: 42),
                SizedBox(height: 8),
                Text(
                  'Crisis Response',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          _item(context, Icons.dashboard, 'Dashboard', '/dashboard'),
          _item(context, Icons.report, 'Incoming Reports', '/incoming'),
          _item(context, Icons.map, 'Reports Map', '/map'),
          _item(context, Icons.add_alert, 'Create Report', '/create'),
          _item(
            context,
            Icons.emergency_share,
            'Active Emergencies',
            '/active',
          ),
          _item(context, Icons.history, 'Emergency History', '/history'),
          _item(
            context,
            Icons.apartment,
            'Facilities Management',
            '/facilities',
          ),
          _item(context, Icons.person, 'Agent Profile', '/profile'),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (_) => false,
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String title,
    String route,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, route);
      },
    );
  }
}
