import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'package:vendorapp/provider/auth_provider.dart';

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
        side: BorderSide(color: colors.border),
      ),

      title: Row(
        children: [
          Icon(Icons.logout_rounded, color: colors.error),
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

      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),

      actions: [
        /// CANCEL
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            "Cancel",
            style: TextStyle(
              color: colors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        /// LOGOUT
        ElevatedButton(
          onPressed: () async {
            final auth = context.read<AuthProvider>();

            /// 🔥 Wait for logout to complete
            await auth.logout();

            if (!context.mounted) return;

            /// Close dialog only
            Navigator.pop(context);

            /// ❌ DO NOT NAVIGATE
            /// AuthGate will auto redirect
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