import 'package:flutter/material.dart';
import 'package:fire_system/feature/auth/login_screen.dart';
import 'package:fire_system/core/services/preferences_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // Direct logout using PreferencesManager
              await PreferencesManager().setBool('isLoggedIn', false);
              
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome to Fire System!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
