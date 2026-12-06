import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../services/emergency_store.dart';
import '../widgets/app_drawer.dart';

// ReportsMapScreen shows emergency report numbers on a map.
class ReportsMapScreen extends StatelessWidget {
  const ReportsMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = EmergencyStore.instance.emergencies
        .where((report) => report.latitude != null && report.longitude != null)
        .toList();

    final markers = reports.map((report) {
      final number =
          int.tryParse(report.id.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      final point = LatLng(report.latitude!, report.longitude!);

      return Marker(
        point: point,
        width: 48,
        height: 48,
        child: GestureDetector(
          onTap: () =>
              Navigator.pushNamed(context, '/details', arguments: report),
          child: Container(
            decoration: BoxDecoration(
              color: _statusColor(report.status),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 4),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              '$number',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }).toList();

    final center = reports.isEmpty
        ? const LatLng(8.4844, -13.2310)
        : LatLng(reports.first.latitude!, reports.first.longitude!);

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Reports Map')),
      drawer: const AppDrawer(),
      body: FlutterMap(
        options: MapOptions(initialCenter: center, initialZoom: 12),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.crisis_monitoring_system',
          ),
          MarkerLayer(markers: markers),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/incoming'),
        icon: const Icon(Icons.list),
        label: const Text('Reports'),
      ),
    );
  }

  Color _statusColor(String status) {
    if (status == 'Resolved') return Colors.green;
    if (status == 'Cancelled') return Colors.grey;
    if (status == 'In Progress') return Colors.blue;
    if (status == 'Assigned') return Colors.purple;
    return Colors.red;
  }
}
