import 'package:vendorapp/model/enquiry_model.dart';
import 'package:vendorapp/utils/network_service.dart';
import 'package:vendorapp/utils/network_string.dart';

class EnquiryService {

  Future<List<EnquiryModel>> fetchEnquiries({
    int limit = 50,
    int skip = 0,
    String? status,
  }) async {

    /// 🔥 Build query params (same as backend supports)
    String url = "${NetworkString.enquiries}?limit=$limit&skip=$skip";

    if (status != null && status.isNotEmpty && status != "All") {
      url += "&status=${status.toLowerCase()}";
    }

    /// 🔥 API CALL (same as login)
    final response = await ApiService.request(
      url,
      method: "GET",
    );

    /// 🔥 Backend response structure
    /// { success: true, data: [], pagination: {} }

    final List list = response["data"] ?? [];

    return list
        .map((e) => EnquiryModel.fromJson(e))
        .toList();
  }
}