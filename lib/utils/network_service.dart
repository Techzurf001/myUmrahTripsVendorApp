import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vendorapp/utils/network_string.dart';

class ApiService {
  static String? _token; // In-memory token
  static final List<void Function(String?)> _listeners = [];
  static Dio? _dio;
  static CookieJar? _cookieJar;

  // -----------------------------
  // DIO INSTANCE WITH COOKIE MANAGEMENT
  // -----------------------------
  static Future<Dio> _getDio() async {
    if (_dio != null) return _dio!;

    // Initialize persistent cookie jar
    final appDocDir = await getApplicationDocumentsDirectory();
    final cookiePath = "${appDocDir.path}/.cookies/";
    _cookieJar = PersistCookieJar(
      storage: FileStorage(cookiePath),
    );

    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    // Add cookie manager interceptor
    _dio!.interceptors.add(CookieManager(_cookieJar!));

    // Add interceptor to check for automatic token rotation
    _dio!.interceptors.add(
      InterceptorsWrapper(
        onResponse: (response, handler) async {
          // Check if backend automatically refreshed our token
          final newToken = response.headers.value('x-access-token') ??
              response.headers.value('X-Access-Token');

          if (newToken != null) {
            log("✅ [ApiService] Backend auto-rotated token via X-Access-Token header");
            await setToken(newToken);
          }

          handler.next(response);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            final responseData = error.response?.data;
            final message = _handle401(responseData);

            // Convert Dio error to Exception for consistent error handling
            handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: Exception(message),
                type: DioExceptionType.badResponse,
                response: error.response,
              ),
            );
          } else {
            handler.next(error);
          }
        },
      ),
    );

    log("✅ [ApiService] Dio initialized with persistent cookie storage");
    return _dio!;
  }

  // -----------------------------
  // TOKEN HANDLING (Equivalent to JS)
  // -----------------------------
  static Future<void> initializeToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString("token");

    if (_token != null) {
      log("✅ [ApiService] Token loaded from storage");
    }
  }

  static String? get token => _token;

  static Future<void> setToken(String? newToken) async {
    _token = newToken;
    final prefs = await SharedPreferences.getInstance();

    if (newToken == null) {
      prefs.remove("token");
      log("🗑️ [ApiService] Token removed");
    } else {
      prefs.setString("token", newToken);
      log("💾 [ApiService] Token saved");
    }

    for (var callback in _listeners) {
      callback(newToken);
    }
  }

  static void onTokenChange(Function(String?) listener) {
    _listeners.add(listener);
  }

  // -----------------------------
  // MAIN REQUEST HANDLER (Using Dio)
  // -----------------------------
  static Future<dynamic> request(
    String url, {
    String method = "GET",
    Map<String, dynamic>? body,
    bool skipInterceptor = false,
  }) async {
    final dio = await _getDio();

    // Prepare headers
    final headers = <String, dynamic>{
      "Content-Type": "application/json",
    };

    // Add Authorization header for protected routes
    if (!skipInterceptor && _token != null) {
      headers["Authorization"] = "Bearer $_token";
    }

    // Log request details
    log("🌐 API Request:");
    log("  Method: $method");
    log("  URL: $url");
    if (body != null) {
      log("  Body: ${jsonEncode(body)}");
    }

    try {
      Response response;

      switch (method.toUpperCase()) {
        case "GET":
          response = await dio.get(
            url,
            options: Options(headers: headers),
          );
          break;
        case "POST":
          response = await dio.post(
            url,
            data: body,
            options: Options(headers: headers),
          );
          break;
        case "PUT":
          response = await dio.put(
            url,
            data: body,
            options: Options(headers: headers),
          );
          break;
        case "DELETE":
          response = await dio.delete(
            url,
            data: body,
            options: Options(headers: headers),
          );
          break;
        case "PATCH":
          response = await dio.patch(
            url,
            data: body,
            options: Options(headers: headers),
          );
          break;
        default:
          throw Exception("Unsupported HTTP method: $method");
      }

      log("✅ [ApiService] Request successful: ${response.statusCode}");
      return response.data;
    } on DioException catch (e) {
      // Handle Dio errors
      log("❌ [ApiService] Request failed:");
      log("  URL: $url");
      log("  Status: ${e.response?.statusCode}");
      log("  Message: ${e.message}");

      if (e.response != null) {
        final statusCode = e.response!.statusCode ?? 0;
        final responseData = e.response!.data;

        // Error message extraction
        String errorMessage;
        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData["message"] ?? "HTTP $statusCode";
        } else if (responseData is String) {
          errorMessage = responseData;
        } else {
          errorMessage = "HTTP $statusCode: ${e.response!.statusMessage ?? 'Request failed'}";
        }

        throw Exception(errorMessage);
      } else {
        // Network error or timeout
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout) {
          throw Exception("Request timeout. Please check your internet connection.");
        } else if (e.type == DioExceptionType.connectionError) {
          throw Exception("Connection failed. Please check your internet connection.");
        } else {
          throw Exception("Request failed: ${e.message}");
        }
      }
    } catch (e) {
      log("❌ [ApiService] Unexpected error: $e");
      rethrow;
    }
  }

  static String _handle401(dynamic responseData) {
    if (responseData is! Map<String, dynamic>) {
      return "Unauthorized";
    }

    final code = responseData["code"];
    final message = responseData["message"];

    if (code == "TOKEN_EXPIRED" ||
        code == "INVALID_REFRESH_TOKEN" ||
        code == "TOKEN_REVOKED") {
      logout();
      return "Session expired. Please login again.";
    }

    return message ?? "Unauthorized";
  }

  // -----------------------------
  // LOGOUT
  // -----------------------------
  static Future<void> logout() async {
    try {
      final dio = await _getDio();
      await dio.post(NetworkString.authLogout);
    } catch (e) {
      log("⚠️ [ApiService] Logout request failed: $e");
    }

    // Clear cookies
    if (_cookieJar != null) {
      await _cookieJar!.deleteAll();
      log("🗑️ [ApiService] Cookies cleared");
    }

    await setToken(null);
  }

  // -----------------------------
  // FILE UPLOAD (FormData)
  // -----------------------------
  static Future<dynamic> uploadFile(
    String url,
    String filePath, {
    String fieldName = "file",
  }) async {
    final dio = await _getDio();

    final formData = FormData.fromMap({
      fieldName: await MultipartFile.fromFile(filePath),
    });

    final headers = <String, dynamic>{};
    if (_token != null) {
      headers["Authorization"] = "Bearer $_token";
    }

    try {
      final response = await dio.post(
        url,
        data: formData,
        options: Options(headers: headers),
      );

      return response.data;
    } on DioException catch (e) {
      log("❌ [ApiService] File upload failed: ${e.message}");
      throw Exception("File upload failed: ${e.message}");
    }
  }
}
