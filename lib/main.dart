import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vendorapp/provider/auth_provider.dart';
import 'package:vendorapp/provider/enquiry_provider.dart';
import 'package:vendorapp/screens/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔥 Initialize Auth BEFORE app starts
  final authProvider = AuthProvider();
  await authProvider.initializeAuth();

  runApp(MyApp(authProvider: authProvider));
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;

  const MyApp({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EnquiryProvider(),
        ),

        /// ✅ Use already initialized provider
        ChangeNotifierProvider.value(
          value: authProvider,
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Vendor Admin',
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xfff5f5f5),
          fontFamily: 'Poppins',
        ),

        /// 🔥 AUTO LOGIN LOGIC HERE
        home: const AuthGate(),
      ),
    );
  }
}