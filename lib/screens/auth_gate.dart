import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vendorapp/provider/auth_provider.dart';
import 'package:vendorapp/screens/authscreen.dart';
import 'package:vendorapp/screens/enquiries_admin_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        /// 🔥 If user + token exists → go to dashboard
        if (auth.isAuthenticated) {
          return const EnquiriesAdminScreen();
        }

        /// ❌ Otherwise show login
        return const Authscreen();
      },
    );
  }
}