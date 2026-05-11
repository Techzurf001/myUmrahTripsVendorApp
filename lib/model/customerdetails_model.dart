class CustomerDetails {
  final String name;
  final String email;
  final String phone;

  CustomerDetails({
    required this.name,
    required this.email,
    required this.phone,
  });

  factory CustomerDetails.fromJson(Map<String, dynamic> json) {
    return CustomerDetails(
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
    );
  }
}