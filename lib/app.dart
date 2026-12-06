import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/incoming_reports_screen.dart';
import 'screens/create_report_screen.dart';
import 'screens/emergency_details_screen.dart';
import 'screens/assign_department_screen.dart';
import 'screens/active_emergencies_screen.dart';
import 'screens/emergency_history_screen.dart';
import 'screens/facilities_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/reports_map_screen.dart';

// CrisisMonitoringApp configures the theme and named routes used throughout the app.
class CrisisMonitoringApp extends StatelessWidget {
  const CrisisMonitoringApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crisis Monitoring System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB71C1C),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F6F8),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFFB71C1C),
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/dashboard': (_) => const DashboardScreen(),
        '/incoming': (_) => const IncomingReportsScreen(),
        '/create': (_) => const CreateReportScreen(),
        '/details': (_) => const EmergencyDetailsScreen(),
        '/assign': (_) => const AssignDepartmentScreen(),
        '/active': (_) => const ActiveEmergenciesScreen(),
        '/history': (_) => const EmergencyHistoryScreen(),
        '/facilities': (_) => const FacilitiesScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/map': (_) => const ReportsMapScreen(),
      },
    );
  }
}
