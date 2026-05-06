import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vendorapp/model/auth_model.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  bool isAuthenticated = false;

  String? error;

  VendorUser? user;
  String? token;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading = true;
      error = null;

      notifyListeners();

      /// Load Local JSON
      final String response =
          await rootBundle.loadString('assets/data/auth.json');

      final data = jsonDecode(response);

      final authResponse = AuthModel.fromJson(data);

      await Future.delayed(const Duration(seconds: 2));

      if (authResponse.success) {
        isAuthenticated = true;

        user = authResponse.vendor;

        token = authResponse.token;
      } else {
        error = "Login Failed";
      }
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;

    notifyListeners();
  }

  void logout() {
    isAuthenticated = false;

    user = null;

    token = null;

    notifyListeners();
  }

  void clearError() {
    error = null;

    notifyListeners();
  }
}