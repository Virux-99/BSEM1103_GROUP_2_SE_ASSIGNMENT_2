import '../models/emergency.dart';

// EmergencyStore: provides shared in-memory emergency data for all screens.
class EmergencyStore {
  static final EmergencyStore instance = EmergencyStore._();
  EmergencyStore._();

  final List<Emergency> emergencies = [
    Emergency(
      id: 'EM-001',
      title: 'Building fire',
      callerName: 'John Doe',
      phone: '0901 234 567',
      location: 'Central Market',
      description: 'Smoke and flames are visible from the second floor.',
      type: 'Fire',
      status: 'Pending',
      latitude: 8.4844,
      longitude: -13.2310,
    ),
    Emergency(
      id: 'EM-002',
      title: 'Road accident',
      callerName: 'Mary Conteh',
      phone: '0802 111 222',
      location: 'Lumley Junction',
      description: 'Two vehicles collided and one person is injured.',
      type: 'Accident',
      status: 'Assigned',
      department: 'Police Department',
      latitude: 8.4755,
      longitude: -13.2348,
    ),
    Emergency(
      id: 'EM-003',
      title: 'Flooded street',
      callerName: 'Mariam Kamara',
      phone: '0765 333 444',
      location: 'Wilberforce',
      description: 'Heavy rain has blocked the main road.',
      type: 'Flood',
      status: 'In Progress',
      department: 'Flood and Disaster Management',
      latitude: 8.4652,
      longitude: -13.2470,
    ),
    Emergency(
      id: 'EM-004',
      title: 'Power outage',
      callerName: 'Samuel Bangura',
      phone: '0888 555 666',
      location: 'Brookfields',
      description: 'Power lines are down near several homes.',
      type: 'Electrical',
      status: 'Resolved',
      department: 'Electricity Department',
      latitude: 8.4921,
      longitude: -13.2234,
    ),
  ];

  void add(Emergency emergency) => emergencies.insert(0, emergency);
}
