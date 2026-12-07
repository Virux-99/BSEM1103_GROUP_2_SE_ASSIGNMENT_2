Crisis Monitoring and Emergency Response System

A Flutter mobile prototype for recording and monitoring emergencies, assigning response departments, and updating incident status.

Features

- Agent login with form validation
- Emergency dashboard and status summaries
- Incoming, active, and historical emergency lists
- Create emergency report form
- Emergency details and department assignment
- Facilities management
- Agent profile
- Named routes, navigation stack, drawer, and bottom navigation
- Shared in-memory emergency data
- Reusable emergency cards and drawer
- GPS location capture for emergency reports
- Numbered OpenStreetMap markers for report locations

Screens

1. Agent Login
2. Dashboard
3. Incoming Reports
4. Create Emergency Report
5. Emergency Details
6. Assign Department
7. Active Emergencies
8. Emergency History
9. Facilities Management
10. Agent Profile

Project Structure

- `lib/models/` — application data models
- `lib/services/` — shared application state
- `lib/screens/` — application screens
- `lib/widgets/` — reusable widgets
- `lib/app.dart` — routes and theme
- `lib/main.dart` — application entry point
- `test/` — widget tests

Run the Project

From the project directory:

```powershell
flutter pub get
flutter test
flutter run -d chrome
```

For Android, configure the Android SDK and licenses, then run:

```powershell
flutter devices
flutter run -d <android-device-id>
```

Android Setup

Run `install_android_sdk.bat`, then `accept_android_licenses.bat`, and finally `create_android_emulator.bat`.

After the emulator appears, run:

```powershell
flutter devices
flutter run -d <emulator-device-id>
```

Place required assignment screenshots in `screenshots/`.
