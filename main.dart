import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/loading_screen.dart';
import 'screens/result_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/history_screen.dart'; // 1. ADD THIS IMPORT (adjust path if needed)

void main() {
  runApp(const CyberGuardAI());
}

class CyberGuardAI extends StatelessWidget {
  const CyberGuardAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CyberGuard AI',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B3D91),
          brightness: Brightness.dark,
        ),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        final args = settings.arguments as Map<String, String>?;

        switch (settings.name) {
          case '/loading':
            return MaterialPageRoute(
              builder: (context) => LoadingScreen(
                appName: args?['appName'] ?? 'WhatsApp',
                appUrl: args?['appUrl'] ?? 'com.whatsapp',
              ),
            );

          case '/result':
  return MaterialPageRoute(
    builder: (context) => CyberGuardResultScreen(
      result: (args?['result'] as Map<String, dynamic>?) ?? {},
    ),
  );

          case '/details':
            return MaterialPageRoute(
              builder: (context) => CyberGuardDetailsScreen(
                appName: args?['appName'] ?? 'WhatsApp',
                appUrl: args?['appUrl'] ?? 'https://amazon-login-security.com',
              ),
            );

          // 2. ADD THIS ROUTE CASE
          case '/history':
            return MaterialPageRoute(
              builder: (context) => const CyberGuardHistoryScreen(),
            );

          default:
            return MaterialPageRoute(
              builder: (context) => const CyberGuardSplashScreen(),
            );
        }
      },
    );
  }
}