import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:vendorapp/model/auth_model.dart';
import 'package:vendorapp/utils/cache_helper.dart';
import 'package:vendorapp/utils/network_service.dart';
import 'package:vendorapp/utils/network_string.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool get isAuthenticated => _user != null && ApiService.token != null;
  bool get isAgent => _user?.isAgent ?? false;
  bool get isAdmin => _user?.isAdmin ?? false;

  /// Initialize auth state from stored token
  Future<void> initializeAuth() async {
    try {
      await ApiService.initializeToken();

      if (ApiService.token != null) {
        log("🔐 Token found, restoring user...");

        _user = await CacheHelper.getCachedUser();

        /// ⚠️ CRITICAL FIX
        if (_user == null) {
          log("⚠️ Token exists but no cached user → clearing session");
          await ApiService.setToken(null);
        } else {
          log("✅ User restored: ${_user!.name}");
        }
      }
    } catch (e) {
      log("🔥 Auth init error: $e");
      _user = null;
    }

    notifyListeners();
  }

  Future<AuthResponse> signIn({
    String? email,
    String? phone,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      log("🔐 [AuthProvider] Signing in user");

      var response = await ApiService.request(
        NetworkString.authLogin,
        method: 'POST',
        body: {
          if (email != null) 'email': email,
          if (phone != null) 'phone': phone,
          'password': password,
        },
      );

      log("✅ [AuthProvider] Login successful");
      _error = null;

      final authResponse = AuthResponse.fromJson(response);

      if (authResponse.accessToken != null) {
        await ApiService.setToken(authResponse.accessToken);
      }

      if (authResponse.user != null) {
        _user = authResponse.user;

        await CacheHelper.cacheUser(_user!);

        log("💾 User cached: ${_user!.name}");
      } else {
        /// ⚠️ SAFETY: If backend doesn't return user
        _error = "User data missing";
        throw Exception(_error);
      }

      notifyListeners();
      return authResponse;
    } catch (e, stack) {
      log("🔥 [AuthProvider] Login failed: $e");
      log("🧵 Stacktrace:\n$stack");
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get current user profile from cache
  /// Note: Backend /api/users/me endpoint is not implemented
  /// User data is cached from login response and loaded from cache on app startup
  Future<UserModel?> getCurrentUser() async {
    try {
      log("🔐 [AuthProvider] Getting current user from cache");

      if (_user != null) {
        log("✅ [AuthProvider] Returning cached user: ${_user!.name}");
        return _user;
      }

      // Try to load from cache if not in memory
      _user = await CacheHelper.getCachedUser();

      if (_user != null) {
        log("✅ [AuthProvider] Loaded user from cache: ${_user!.name}");
        notifyListeners();
        return _user;
      }

      log("⚠️ [AuthProvider] No cached user found");
      return null;
    } catch (e) {
      log("🔥 [AuthProvider] Failed to get current user: $e");
      return null;
    }
  }

  /// Refresh token
  Future<bool> refreshToken() async {
    try {
      log("🔐 [AuthProvider] Refreshing token");

      var response = await ApiService.request(
        NetworkString.authRefresh,
        method: 'POST',
      );

      if (response['accessToken'] != null) {
        await ApiService.setToken(response['accessToken']);
        log("✅ [AuthProvider] Token refreshed");
        return true;
      }

      return false;
    } catch (e) {
      log("🔥 [AuthProvider] Failed to refresh token: $e");
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      log("🔐 [AuthProvider] Logging out");

      // Call logout endpoint (best effort, don't fail if it errors)
      try {
        await ApiService.request(NetworkString.authLogout, method: 'POST');
      } catch (e) {
        log("⚠️ [AuthProvider] Logout endpoint failed: $e");
      }

      // Clear local state regardless
      await ApiService.setToken(null);

      // Clear cached user data
      await CacheHelper.clearCachedUser();

      _user = null;
      _error = null;

      log("✅ [AuthProvider] Logged out successfully");
      notifyListeners();
    } catch (e) {
      log("🔥 [AuthProvider] Logout failed: $e");
    }
  }
}
