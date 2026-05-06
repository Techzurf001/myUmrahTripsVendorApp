import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'package:vendorapp/provider/auth_provider.dart';
import 'package:vendorapp/screens/authscreen.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = ThemeHelper.getColors(context);

    return AlertDialog(
      backgroundColor: colors.cardBackground,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: colors.border,
        ),
      ),

      title: Row(
        children: [
          Icon(
            Icons.logout_rounded,
            color: colors.error,
          ),

          const SizedBox(width: 10),

          Text(
            "Logout",
            style: TextStyle(
              color: colors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      content: Text(
        "Are you sure you want to logout?",
        style: TextStyle(
          color: colors.textSecondary,
          fontSize: 15,
        ),
      ),

      actionsPadding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16,
      ),

      actions: [
        /// CANCEL BUTTON
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: TextButton.styleFrom(
            foregroundColor: colors.textSecondary,
          ),
          child: Text(
            "Cancel",
            style: TextStyle(
              color: colors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        /// LOGOUT BUTTON
        ElevatedButton(
          onPressed: () {
            context.read<AuthProvider>().logout();

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => const Authscreen(),
              ),
              (route) => false,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.error,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            "Logout",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}