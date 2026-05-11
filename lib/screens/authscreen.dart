import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'package:vendorapp/provider/auth_provider.dart';
import 'package:vendorapp/screens/enquiries_admin_screen.dart';

class Authscreen extends StatefulWidget {
  const Authscreen({super.key});

  @override
  State<Authscreen> createState() => _AuthscreenState();
}

class _AuthscreenState extends State<Authscreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();

    /// Auto redirect if already logged in
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // final provider = Provider.of<AuthProvider>(context, listen: false);

      // if (provider.isAuthenticated) {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(
      //       builder: (_) => const EnquiriesAdminScreen(),
      //     ),
      //   );
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = ThemeHelper.getColors(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Consumer<AuthProvider>(
            builder: (context, provider, child) {
              return Center(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: colors.primary.withOpacity(.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.storefront,
                            size: 40,
                            color: colors.primary,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "Vendor App",
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: colors.textPrimary,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "Sign in to continue",
                          style: GoogleFonts.inter(color: colors.textSecondary),
                        ),

                        const SizedBox(height: 40),

                        /// EMAIL FIELD
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: colors.cardBackground,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: colors.border),
                          ),
                          child: TextFormField(
                            controller: _emailController,
                            cursorColor: colors.primary,
                            style: TextStyle(color: colors.textPrimary),
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Email required";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Email",
                              hintStyle: TextStyle(color: colors.textSecondary),
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// PASSWORD FIELD
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: colors.cardBackground,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: colors.border),
                          ),
                          child: TextFormField(
                            controller: _passwordController,
                            cursorColor: colors.primary,
                            obscureText: obscurePassword,
                            style: TextStyle(color: colors.textPrimary),
                            validator: (v) {
                              if (v == null || v.length < 6) {
                                return "Minimum 6 characters";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Password",
                              hintStyle: TextStyle(color: colors.textSecondary),
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: colors.textSecondary,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        /// LOGIN BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: provider.isLoading
                                ? null
                                : () async {
                                    if (!_formKey.currentState!.validate())
                                      return;

                                    await _handleLogin(provider);
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: provider.isLoading
                                ? LoadingAnimationWidget.inkDrop(
                                    color: Colors.white,
                                    size: 26,
                                  )
                                : Text(
                                    "Sign In",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// LOGIN HANDLER (CLEAN FLOW)
  Future<void> _handleLogin(AuthProvider provider) async {
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showSnack("Please fill all fields", isError: true);
      return;
    }

    try {
      await provider.signIn(email: email, password: password);

      if (!mounted) return;

      if (provider.isAuthenticated) {
        _showSnack("Login successful", isError: false);

        /// 🔥 JUST POP (AuthGate will handle redirect)
        // Navigator.pop(context);
      } else {
        _showSnack(provider.error ?? "Login failed", isError: true);
      }
    } catch (e) {
      if (!mounted) return;
      _showSnack(provider.error ?? "Login failed", isError: true);
    }
  }

  /// SNACKBAR HELPER
  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }
}
