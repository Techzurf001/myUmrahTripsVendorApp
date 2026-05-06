class EnquiryModel {
  final int id;
  final String customerName;
  final String packageName;
  final String price;
  final String createdDate;
  final String status;

  final PackageDetails packageDetails;
  final CustomerDetails customerDetails;
  final String message;

  EnquiryModel({
    required this.id,
    required this.customerName,
    required this.packageName,
    required this.price,
    required this.createdDate,
    required this.status,
    required this.packageDetails,
    required this.customerDetails,
    required this.message,
  });

  factory EnquiryModel.fromJson(Map<String, dynamic> json) {
    return EnquiryModel(
      id: json["id"] ?? 0,
      customerName: json["customer_name"] ?? "",
      packageName: json["package_name"] ?? "",
      price: json["price"] ?? "",
      createdDate: json["created_date"] ?? "",
      status: json["status"] ?? "",

      packageDetails: PackageDetails.fromJson(
        json["package_details"] ?? {},
      ),

      customerDetails: CustomerDetails.fromJson(
        json["customer_details"] ?? {},
      ),

      message: json["message"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "customer_name": customerName,
      "package_name": packageName,
      "price": price,
      "created_date": createdDate,
      "status": status,
      "package_details": packageDetails.toJson(),
      "customer_details": customerDetails.toJson(),
      "message": message,
    };
  }
}

class PackageDetails {
  final String title;
  final String destination;
  final String duration;
  final String price;

  PackageDetails({
    required this.title,
    required this.destination,
    required this.duration,
    required this.price,
  });

  factory PackageDetails.fromJson(Map<String, dynamic> json) {
    return PackageDetails(
      title: json["title"] ?? "",
      destination: json["destination"] ?? "",
      duration: json["duration"] ?? "",
      price: json["price"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "destination": destination,
      "duration": duration,
      "price": price,
    };
  }
}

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

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "phone": phone,
    };
  }
}