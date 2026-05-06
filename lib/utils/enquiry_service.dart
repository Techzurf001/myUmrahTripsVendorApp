import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:vendorapp/model/enquiry_model.dart';

class EnquiryService {

  Future<List<EnquiryModel>> fetchEnquiries() async {

    /// Load JSON from assets
    final String response =
        await rootBundle.loadString(
      'assets/data/enquiry.json',
    );

    /// Decode JSON
    final List<dynamic> decodedData =
        jsonDecode(response);

    /// Convert to model list
    return decodedData
        .map(
          (json) => EnquiryModel.fromJson(json),
        )
        .toList();
  }
}