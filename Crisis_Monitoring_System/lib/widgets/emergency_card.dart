import 'package:flutter/material.dart';

import '../models/emergency.dart';

// EmergencyCard: reusable card for displaying an emergency report.
class EmergencyCard extends StatelessWidget {
  const EmergencyCard({
    super.key,
    required this.emergency,
    required this.onTap,
  });

  final Emergency emergency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: _statusColor(emergency.status)
              .withValues(alpha: 0.15),
          foregroundColor: _statusColor(emergency.status),
          child: const Icon(Icons.warning_amber),
        ),
        title: Text(
          emergency.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            '${emergency.id} • ${emergency.location}\nDepartment: ${emergency.department}',
          ),
        ),
        isThreeLine: true,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.arrow_forward_ios, size: 16),
            const SizedBox(height: 8),
            Text(
              emergency.status,
              style: TextStyle(
                color: _statusColor(emergency.status),
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  Color _statusColor(String status) {
    if (status == 'Resolved') return Colors.green;
    if (status == 'Cancelled') return Colors.grey;
    if (status == 'In Progress') return Colors.blue;
    if (status == 'Assigned') return Colors.purple;
    return Colors.orange;
  }
}
