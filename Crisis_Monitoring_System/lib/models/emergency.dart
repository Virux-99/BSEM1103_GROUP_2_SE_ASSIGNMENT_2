// Emergency model: represents one crisis report in the application.
class Emergency {
  Emergency({
    required this.id,
    required this.title,
    required this.callerName,
    required this.phone,
    required this.location,
    required this.description,
    required this.type,
    required this.status,
    this.department = 'Unassigned',
    this.latitude,
    this.longitude,
  });

  final String id;
  final String title;
  final String callerName;
  final String phone;
  final String location;
  final String description;
  final String type;
  String status;
  String department;
  final double? latitude;
  final double? longitude;
}
