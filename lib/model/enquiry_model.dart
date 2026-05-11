import 'package:vendorapp/model/customerdetails_model.dart';
import 'package:vendorapp/model/packagedetails_model.dart';

class EnquiryModel {
  final String id;
  final String status;
  final String message;
  final DateTime createdAt;

  final PackageDetails packageDetails;
  final CustomerDetails customerDetails;

  EnquiryModel({
    required this.id,
    required this.status,
    required this.message,
    required this.createdAt,
    required this.packageDetails,
    required this.customerDetails,
  });

  factory EnquiryModel.fromJson(Map<String, dynamic> json) {
    return EnquiryModel(
      id: json["_id"] ?? "",

      status: json["status"] ?? "",

      message: json["message"] ?? "",

      createdAt: DateTime.tryParse(json["createdAt"] ?? "") ??
          DateTime.now(),

      packageDetails: PackageDetails.fromJson(
        json["packageDetails"] ?? {},
      ),

      customerDetails: CustomerDetails.fromJson(
        json["userDetails"] ?? {},
      ),
    );
  }

  /// 🔥 UI HELPERS (NO UI CHANGE NEEDED)
  String get customerName => customerDetails.name;

  String get packageName => packageDetails.title;

  String get price => "₹${packageDetails.price}";

  String get createdDate =>
      "${createdAt.day}/${createdAt.month}/${createdAt.year}";
}