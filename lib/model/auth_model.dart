class UserModel {
  UserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.role,
    this.status,
    this.agentId,
  });

  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? role; // user, agent, admin, superadmin
  final String? status; // active, pending_payment, inactive
  final String? agentId; // If user has agent record

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      role: json['role'],
      status: json['status'],
      agentId: json['agentId'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
        'status': status,
        'agentId': agentId,
      };

  bool get isAgent => role == 'agent';
  bool get isAdmin => role == 'admin' || role == 'superadmin';
  bool get isActive => status == 'active';
  bool get isPendingPayment => status == 'pending_payment';
}

class AuthResponse {
  AuthResponse({
    this.success,
    this.message,
    this.accessToken,
    this.user,
  });

  final bool? success;
  final String? message;
  final String? accessToken;
  final UserModel? user;

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: json['success'],
      message: json['message'],
      accessToken: json['accessToken'],
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }
}
