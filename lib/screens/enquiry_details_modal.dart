import 'package:flutter/material.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'package:vendorapp/model/enquiry_model.dart';

class EnquiryDetailsModal extends StatelessWidget {
  final EnquiryModel enquiry;

  const EnquiryDetailsModal({
    super.key,
    required this.enquiry,
  });

  Widget buildSectionTitle(
    BuildContext context,
    String title,
  ) {
    final colors = ThemeHelper.getColors(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: colors.textPrimary,
        ),
      ),
    );
  }

  Widget buildDetailItem(
    BuildContext context,
    String title,
    String value,
  ) {
    final colors = ThemeHelper.getColors(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: colors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard({
    required BuildContext context,
    required Widget child,
  }) {
    final colors = ThemeHelper.getColors(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colors.border,
        ),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = ThemeHelper.getColors(context);

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                /// DRAG HANDLE
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    margin:
                        const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: colors.divider,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                  ),
                ),

                /// TITLE
                Text(
                  "Enquiry Details",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: colors.textPrimary,
                  ),
                ),

                const SizedBox(height: 24),

                /// PACKAGE DETAILS
                buildSectionTitle(
                  context,
                  "Package Details",
                ),

                buildCard(
                  context: context,
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      buildDetailItem(
                        context,
                        "Title",
                        enquiry.packageDetails.title,
                      ),

                      buildDetailItem(
                        context,
                        "Destination",
                        enquiry.packageDetails.destination,
                      ),

                      buildDetailItem(
                        context,
                        "Duration",
                        enquiry.packageDetails.duration,
                      ),

                      buildDetailItem(
                        context,
                        "Price",
                        "₹${enquiry.packageDetails.price}",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// CUSTOMER DETAILS
                buildSectionTitle(
                  context,
                  "Customer Details",
                ),

                buildCard(
                  context: context,
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      buildDetailItem(
                        context,
                        "Name",
                        enquiry.customerDetails.name,
                      ),

                      buildDetailItem(
                        context,
                        "Email",
                        enquiry.customerDetails.email,
                      ),

                      buildDetailItem(
                        context,
                        "Phone",
                        enquiry.customerDetails.phone,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// MESSAGE
                buildSectionTitle(
                  context,
                  "Customer Message",
                ),

                buildCard(
                  context: context,
                  child: Text(
                    enquiry.message,
                    style: TextStyle(
                      fontSize: 15,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}