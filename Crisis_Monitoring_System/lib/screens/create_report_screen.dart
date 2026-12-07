import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../models/emergency.dart';
import '../services/emergency_store.dart';

// CreateReportScreen provides a validated form for manually entering a caller's emergency.
class CreateReportScreen extends StatefulWidget {
  const CreateReportScreen({super.key});
  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _caller = TextEditingController();
  final _phone = TextEditingController();
  final _location = TextEditingController();
  final _description = TextEditingController();
  String _type = 'Fire';
  bool _isLocating = false;
  double? _latitude;
  double? _longitude;

  @override
  void dispose() {
    for (final controller in [
      _title,
      _caller,
      _phone,
      _location,
      _description,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Emergency Report')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Emergency title',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Enter an emergency title'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _caller,
              decoration: const InputDecoration(
                labelText: 'Caller name',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Enter the caller name'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone number',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  v == null || v.replaceAll(RegExp(r'[^0-9]'), '').length < 7
                  ? 'Enter a valid phone number'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _location,
              decoration: InputDecoration(
                labelText: 'Emergency location',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  tooltip: 'Use current location',
                  onPressed: _isLocating ? null : _captureLocation,
                  icon: _isLocating
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.my_location),
                ),
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Enter the location' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: const InputDecoration(
                labelText: 'Emergency type',
                border: OutlineInputBorder(),
              ),
              items: const [
                'Fire',
                'Accident',
                'Flood',
                'Electrical',
                'Medical',
                'Crime',
              ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => _type = v!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Incident description',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().length < 10
                  ? 'Description must have at least 10 characters'
                  : null,
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _saveReport,
                icon: const Icon(Icons.save),
                label: const Text('SAVE REPORT'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _captureLocation,
                icon: _isLocating
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      )
                    : const Icon(Icons.location_on),
                label: Text(
                  _isLocating ? 'Capturing location...' : 'CAPTURE LOCATION',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveReport() {
    if (!_formKey.currentState!.validate()) return;
    final id =
        'EM-${(EmergencyStore.instance.emergencies.length + 1).toString().padLeft(3, '0')}';
    EmergencyStore.instance.add(
      Emergency(
        id: id,
        title: _title.text.trim(),
        callerName: _caller.text.trim(),
        phone: _phone.text.trim(),
        location: _location.text.trim(),
        description: _description.text.trim(),
        type: _type,
        status: 'Pending',
        latitude: _latitude,
        longitude: _longitude,
      ),
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Emergency report created')));
    Navigator.pushReplacementNamed(context, '/incoming');
  }

  Future<void> _captureLocation() async {
    setState(() => _isLocating = true);

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled');
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Location permission was denied');
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      String locationText =
          'Latitude: ${position.latitude.toStringAsFixed(6)}, '
          'Longitude: ${position.longitude.toStringAsFixed(6)}';

      _latitude = position.latitude;
      _longitude = position.longitude;
      _location.text = locationText;
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLocating = false);
    }
  }
}
