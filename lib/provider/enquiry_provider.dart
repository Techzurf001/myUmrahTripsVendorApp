import 'package:flutter/material.dart';
import 'package:vendorapp/model/enquiry_model.dart';
import 'package:vendorapp/utils/enquiry_service.dart';

class EnquiryProvider extends ChangeNotifier {
  final EnquiryService _service = EnquiryService();

  List<EnquiryModel> _enquiries = [];
  List<EnquiryModel> get enquiries => _enquiries;

  bool isLoading = false;
  String? error;

  String selectedFilter = "All";

  Future<void> loadEnquiries() async {
    try {
      isLoading = true;
      notifyListeners();

      _enquiries = await _service.fetchEnquiries(status: selectedFilter);
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  void changeFilter(String value) {
    selectedFilter = value;
    notifyListeners();
  }

  List<EnquiryModel> get filteredEnquiries {
    if (selectedFilter == "All") return _enquiries;

    return _enquiries.where((e) {
      return e.status.toLowerCase() == selectedFilter.toLowerCase();
    }).toList();
  }

  /// 🔥 Dynamic summary counts
  int get total => _enquiries.length;

  int countByStatus(String status) {
    return _enquiries
        .where((e) => e.status.toLowerCase() == status.toLowerCase())
        .length;
  }
}
