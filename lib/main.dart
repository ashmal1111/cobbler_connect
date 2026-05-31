import 'package:flutter/material.dart';
import 'core/theme/app_colors.dart';
import 'presentation/auth/login_screen.dart';
import 'presentation/home/customer_home_screen.dart';
import 'presentation/cobbler/cobbler_dashboard_screen.dart';

void main() {
  runApp(const CobblerConnectApp());
}

class CobblerConnectApp extends StatelessWidget {
  const CobblerConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CobblerConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.light(primary: AppColors.primary, secondary: AppColors.secondary),
        appBarTheme: const AppBarTheme(elevation: 0, backgroundColor: Colors.white),
        elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)))),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/customer-home': (context) => const CustomerHomeScreen(),
        '/cobbler-dashboard': (context) => const CobblerDashboardScreen(),
      },
    );
  }
}
