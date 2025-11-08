import 'package:flutter/material.dart';
import '../presentation/health_dashboard_screen/health_dashboard_screen.dart';
import '../presentation/child_data_entry_screen/child_data_entry_screen.dart';
import '../presentation/child_health_diagnosis_screen/child_health_diagnosis_screen.dart';

class AppRoutes {
  static const String healthDashboardScreen = '/health_dashboard_screen';
  static const String healthDashboardScreenInitialPage ='/health_dashboard_screen_initial_page';
  static const String childDataEntryScreen = '/child_data_entry_screen';
  static const String childHealthDiagnosisScreen = '/child_health_diagnosis_screen';

  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
        healthDashboardScreen: (context) => HealthDashboardScreen(),
        childDataEntryScreen: (context) => ChildDataEntryScreen(),
        childHealthDiagnosisScreen: (context) => ChildHealthDiagnosisScreen(),
        initialRoute: (context) => HealthDashboardScreen()
      };
}
