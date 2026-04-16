import 'package:flutter/material.dart';

// Profile is embedded in the dashboard's _ProfileTab.
// This standalone route is a convenience alias.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Redirect to dashboard profile tab
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    });
    return const SizedBox();
  }
}
