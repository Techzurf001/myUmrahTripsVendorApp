import 'package:flutter/material.dart';
import 'package:vendorapp/model/enquiry_model.dart';
import 'package:vendorapp/utils/enquiry_service.dart';

class EnquiryProvider extends ChangeNotifier {

  final EnquiryService _service = EnquiryService();

  List<EnquiryModel> _enquiries = [];

  bool isLoading = false;

  String selectedFilter = "All";

  List<EnquiryModel> get enquiries => _enquiries;

  /// LOAD DATA
  Future<void> loadEnquiries() async {
    isLoading = true;
    notifyListeners();

    try {
      _enquiries = await _service.fetchEnquiries();
    } catch (e) {
      debugPrint(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }

  /// FILTER
  void changeFilter(String value) {
    selectedFilter = value;
    notifyListeners();
  }

  /// FILTERED LIST
  List<EnquiryModel> get filteredEnquiries {

    if (selectedFilter == "All") {
      return _enquiries;
    }

    return _enquiries.where((e) {
      return e.status.toLowerCase() ==
          selectedFilter.toLowerCase();
    }).toList();
  }
}