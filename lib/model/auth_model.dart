class VendorUser {
  final int id;
  final String name;
  final String email;

  VendorUser({
    required this.id,
    required this.name,
    required this.email,
  });

  factory VendorUser.fromJson(Map<String, dynamic> json) {
    return VendorUser(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }
}

class AuthModel {
  final bool success;
  final String token;
  final VendorUser vendor;

  AuthModel({
    required this.success,
    required this.token,
    required this.vendor,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      success: json['success'],
      token: json['token'],
      vendor: VendorUser.fromJson(json['vendor']),
    );
  }
}