import 'package:flutter/material.dart';

import '../models/emergency.dart';

// AssignDepartmentScreen lets an agent assign a department and update the status.
class AssignDepartmentScreen extends StatefulWidget {
  const AssignDepartmentScreen({super.key});
  @override
  State<AssignDepartmentScreen> createState() => _AssignDepartmentScreenState();
}

class _AssignDepartmentScreenState extends State<AssignDepartmentScreen> {
  String _department = 'Police Department';
  String _status = 'Assigned';

  @override
  Widget build(BuildContext context) {
    final emergency = ModalRoute.of(context)?.settings.arguments as Emergency?;
    if (emergency == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Assign Department')),
        body: const Center(child: Text('Emergency not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Assign Department')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.warning_amber, color: Colors.red),
              title: Text(emergency.title),
              subtitle: Text(emergency.id),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _department,
            decoration: const InputDecoration(
              labelText: 'Response department',
              border: OutlineInputBorder(),
            ),
            items: const [
              'Police Department',
              'Fire Department',
              'Electricity Department',
              'Flood and Disaster Management',
              'Medical Emergency Service',
            ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) => setState(() => _department = v!),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _status,
            decoration: const InputDecoration(
              labelText: 'Emergency status',
              border: OutlineInputBorder(),
            ),
            items: const [
              'Pending',
              'Assigned',
              'In Progress',
              'Resolved',
              'Cancelled',
            ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) => setState(() => _status = v!),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                emergency.department = _department;
                emergency.status = _status;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Assigned to $_department')),
                );
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/active',
                  (_) => false,
                );
              },
              icon: const Icon(Icons.check),
              label: const Text('CONFIRM ASSIGNMENT'),
            ),
          ),
        ],
      ),
    );
  }
}
