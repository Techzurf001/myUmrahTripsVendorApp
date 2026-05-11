class NetworkString {
  // Configuration: Set to true when testing on real device, false for emulator
  static const bool _useRealDevice = true;

  // Your computer's local network IP (found via ipconfig on Windows)
  static const String _localIp = "192.168.1.12";

  static const String baseUrl =
      bool.fromEnvironment("dart.vm.product")
          ? "https://api.myumrahtrips.com"   // Production
          : _useRealDevice
              ? "http://$_localIp:8080"    // Real device development
              : "http://10.0.2.2:8080";   // Emulator development

  static String endpoint(String path) => "$baseUrl/api/$path";

  // AUTH
  static String get authLogin => endpoint("users/login");
  static String get authRefresh => endpoint("users/refresh");
  static String get authLogout => endpoint("users/logout");

  // Enquiry
  static String get enquiries => endpoint("enquiries");

  // VISIT
  static String get vistHistory => endpoint("salesman/visits/history");
  static String visitHistoryFiltered({int days = 30, int limit = 100}) {
    final startDate = DateTime.now().subtract(Duration(days: days));
    final formatted = "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
    return endpoint("salesman/visits/history?startDate=$formatted&limit=$limit");
  }
  static String get checkIn => endpoint("salesman/check-in");
  static String checkOut(String visitId) => endpoint("salesman/check-out/$visitId");
}
