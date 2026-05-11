import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:vendorapp/model/auth_model.dart';
import 'package:flutter/foundation.dart';

/// Helper class for managing offline data caching using SharedPreferences
/// iOS and Android compatible
class CacheHelper {
  // Cache keys
  static const String _vendorsKey = 'cached_vendors';
  static const String _agentsKey = 'cached_agents';
  static const String _servicesKey = 'cached_services';
  static const String _citiesKey = 'cached_cities';
  static const String _packagesKey = 'cached_packages';
  static const String _favoritesKey = 'cached_favorites';
  static const String _userKey = 'cached_user';
  static const String _lastUpdateKey = 'last_update';

  /// Save a string value to cache
  static Future<bool> saveString(String key, String value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(key, value);
    } catch (e) {
      print('Error saving string to cache: $e');
      return false;
    }
  }

  /// Get a string value from cache
  static Future<String?> getString(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(key);
    } catch (e) {
      print('Error getting string from cache: $e');
      return null;
    }
  }

  /// Save vendors list to cache
  static Future<bool> saveVendors(List<Map<String, dynamic>> vendors) async {
    try {
      final String jsonString = json.encode(vendors);
      return await saveString(_vendorsKey, jsonString);
    } catch (e) {
      print('Error saving vendors: $e');
      return false;
    }
  }

  /// Get vendors list from cache
  static Future<List<Map<String, dynamic>>?> getVendors() async {
    try {
      final String? jsonString = await getString(_vendorsKey);
      if (jsonString != null) {
        final List<dynamic> decoded = json.decode(jsonString);
        return decoded.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      print('Error getting vendors: $e');
      return null;
    }
  }

  /// Save agents list to cache
  static Future<bool> saveAgents(List<Map<String, dynamic>> agents) async {
    try {
      final String jsonString = json.encode(agents);
      return await saveString(_agentsKey, jsonString);
    } catch (e) {
      print('Error saving agents: $e');
      return false;
    }
  }

  /// Get agents list from cache
  static Future<List<Map<String, dynamic>>?> getAgents() async {
    try {
      final String? jsonString = await getString(_agentsKey);
      if (jsonString != null) {
        final List<dynamic> decoded = json.decode(jsonString);
        return decoded.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      print('Error getting agents: $e');
      return null;
    }
  }

  /// Save services list to cache
  static Future<bool> saveServices(List<Map<String, dynamic>> services) async {
    try {
      final String jsonString = json.encode(services);
      return await saveString(_servicesKey, jsonString);
    } catch (e) {
      print('Error saving services: $e');
      return false;
    }
  }

  /// Get services list from cache
  static Future<List<Map<String, dynamic>>?> getServices() async {
    try {
      final String? jsonString = await getString(_servicesKey);
      if (jsonString != null) {
        final List<dynamic> decoded = json.decode(jsonString);
        return decoded.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      print('Error getting services: $e');
      return null;
    }
  }

  /// Save cities list to cache
  static Future<bool> saveCities(List<Map<String, dynamic>> cities) async {
    try {
      final String jsonString = json.encode(cities);
      return await saveString(_citiesKey, jsonString);
    } catch (e) {
      print('Error saving cities: $e');
      return false;
    }
  }

  /// Get cities list from cache
  static Future<List<Map<String, dynamic>>?> getCities() async {
    try {
      final String? jsonString = await getString(_citiesKey);
      if (jsonString != null) {
        final List<dynamic> decoded = json.decode(jsonString);
        return decoded.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      print('Error getting cities: $e');
      return null;
    }
  }

  /// Save packages list to cache
  static Future<bool> savePackages(List<Map<String, dynamic>> packages) async {
    try {
      final String jsonString = json.encode(packages);
      return await saveString(_packagesKey, jsonString);
    } catch (e) {
      print('Error saving packages: $e');
      return false;
    }
  }

  /// Get packages list from cache
  static Future<List<Map<String, dynamic>>?> getPackages() async {
    try {
      final String? jsonString = await getString(_packagesKey);
      if (jsonString != null) {
        final List<dynamic> decoded = json.decode(jsonString);
        return decoded.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      print('Error getting packages: $e');
      return null;
    }
  }

  /// Save favorites list (stores IDs as JSON array)
  static Future<bool> saveFavorites(List<int> favoriteIds) async {
    try {
      final String jsonString = json.encode(favoriteIds);
      return await saveString(_favoritesKey, jsonString);
    } catch (e) {
      print('Error saving favorites: $e');
      return false;
    }
  }

  /// Get favorites list
  static Future<List<int>> getFavorites() async {
    try {
      final String? jsonString = await getString(_favoritesKey);
      if (jsonString != null) {
        final List<dynamic> decoded = json.decode(jsonString);
        return decoded.cast<int>();
      }
      return [];
    } catch (e) {
      print('Error getting favorites: $e');
      return [];
    }
  }

  /// Cache user profile data
  static Future<bool> cacheUser(UserModel user) async {
    try {
      final jsonString = json.encode(user.toJson());
      return await saveString(_userKey, jsonString);
    } catch (e) {
      debugPrint('Error caching user: $e');
      return false;
    }
  }

  /// Get cached user profile data
  static Future<UserModel?> getCachedUser() async {
    try {
      final String? jsonString = await getString(_userKey);
      if (jsonString != null) {
        final Map<String, dynamic> decoded = json.decode(jsonString);
        return UserModel.fromJson(decoded);
      }
      return null;
    } catch (e) {
      debugPrint('Error getting cached user: $e');
      return null;
    }
  }

  /// Clear cached user profile data
  static Future<bool> clearCachedUser() async {
    try {
      return await clear(_userKey);
    } catch (e) {
      debugPrint('Error clearing cached user: $e');
      return false;
    }
  }

  /// Save last update timestamp
  static Future<bool> saveLastUpdate() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    return await saveString(_lastUpdateKey, timestamp);
  }

  /// Get last update timestamp
  static Future<DateTime?> getLastUpdate() async {
    try {
      final String? timestamp = await getString(_lastUpdateKey);
      if (timestamp != null) {
        return DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
      }
      return null;
    } catch (e) {
      print('Error getting last update: $e');
      return null;
    }
  }

  /// Clear specific cache key
  static Future<bool> clear(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(key);
    } catch (e) {
      print('Error clearing cache: $e');
      return false;
    }
  }

  /// Clear all cached data
  static Future<bool> clearAll() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.clear();
    } catch (e) {
      print('Error clearing all cache: $e');
      return false;
    }
  }

  /// Check if cache exists for a specific key
  static Future<bool> hasCache(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.containsKey(key);
    } catch (e) {
      print('Error checking cache: $e');
      return false;
    }
  }

  /// Check if data is stale (older than specified duration)
  static Future<bool> isCacheStale(Duration maxAge) async {
    final lastUpdate = await getLastUpdate();
    if (lastUpdate == null) return true;

    final age = DateTime.now().difference(lastUpdate);
    return age > maxAge;
  }
}
