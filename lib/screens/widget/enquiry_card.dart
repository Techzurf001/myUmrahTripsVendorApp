import 'package:flutter/material.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'package:vendorapp/model/enquiry_model.dart';
import 'package:vendorapp/screens/enquiry_details_modal.dart';
import 'package:vendorapp/screens/widget/status_chip.dart';

class EnquiryCard extends StatelessWidget {
  final EnquiryModel enquiry;

  const EnquiryCard({
    super.key,
    required this.enquiry,
  });

  @override
  Widget build(BuildContext context) {
    final colors = ThemeHelper.getColors(context);

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => EnquiryDetailsModal(
            enquiry: enquiry,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: colors.cardBackground,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: colors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.shadow,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              children: [
                Expanded(
                  child: Text(
                    enquiry.customerName,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: colors.textPrimary,
                    ),
                  ),
                ),

                StatusChip(
                  status: enquiry.status,
                ),
              ],
            ),

            const SizedBox(height: 8),

            /// PACKAGE NAME
            Text(
              enquiry.packageName,
              style: TextStyle(
                color: colors.textSecondary,
              ),
            ),

            const SizedBox(height: 24),

            /// PRICE & DATE
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "PRICE",
                        style: TextStyle(
                          color: colors.textSecondary,
                          fontSize: 12,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        enquiry.price,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight:
                              FontWeight.bold,
                          color:
                              colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CREATED DATE",
                        style: TextStyle(
                          color: colors.textSecondary,
                          fontSize: 12,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        enquiry.createdDate,
                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
                          color:
                              colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// VIEW DETAILS
            Center(
              child: Row(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  Text(
                    "View Details",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),

                  const SizedBox(width: 6),

                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: colors.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}