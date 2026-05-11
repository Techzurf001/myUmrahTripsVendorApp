import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'package:vendorapp/provider/enquiry_provider.dart';
import 'package:vendorapp/screens/widget/enquiry_card.dart';
import 'package:vendorapp/screens/widget/logout_dialog.dart';
import 'package:vendorapp/screens/widget/summary_card.dart';

class EnquiriesAdminScreen extends StatefulWidget {
  const EnquiriesAdminScreen({super.key});

  @override
  State<EnquiriesAdminScreen> createState() => _EnquiriesAdminScreenState();
}

class _EnquiriesAdminScreenState extends State<EnquiriesAdminScreen> {
  final List<String> filters = const [
    "All",
    "Pending",
    "Contacted",
    "Confirmed",
    "Cancelled",
    "Completed",
  ];

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<EnquiryProvider>().loadEnquiries();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = ThemeHelper.getColors(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Consumer<EnquiryProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return Center(
                child: CircularProgressIndicator(color: colors.primary),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// HEADER
                  Row(
                    children: [
                      // Icon(
                      //   Icons.menu,
                      //   color: colors.textPrimary,
                      // ),
                      const SizedBox(width: 12),

                      Text(
                        "Enquiries Admin",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: colors.textPrimary,
                        ),
                      ),

                      const Spacer(),

                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => const LogoutDialog(),
                          );
                        },
                        child: CircleAvatar(
                          backgroundColor: colors.cardBackground,
                          child: Icon(Icons.person, color: colors.textPrimary),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// SUMMARY CARDS
                  SizedBox(
                    height: 100,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          SummaryCard(
                            title: "All",
                            count: provider.total.toString(),
                            color: Colors.black,
                          ),

                          SummaryCard(
                            title: "Pending",
                            count: provider.countByStatus("pending").toString(),
                            color: Colors.orange,
                          ),

                          SummaryCard(
                            title: "Confirmed",
                            count: provider
                                .countByStatus("confirmed")
                                .toString(),
                            color: Colors.green,
                          ),

                          SummaryCard(
                            title: "Contacted",
                            count: provider
                                .countByStatus("contacted")
                                .toString(),
                            color: Colors.blue,
                          ),

                          SummaryCard(
                            title: "Cancelled",
                            count: provider
                                .countByStatus("cancelled")
                                .toString(),
                            color: Colors.red,
                          ),

                          SummaryCard(
                            title: "Completed",
                            count: provider
                                .countByStatus("completed")
                                .toString(),
                            color: Colors.green,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// FILTERS
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: filters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final filter = filters[index];

                        final isSelected = provider.selectedFilter == filter;

                        return GestureDetector(
                          onTap: () async{
                            provider.changeFilter(filter);
                            await provider.loadEnquiries();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? colors.primary
                                  : colors.cardBackground,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: colors.border),
                            ),
                            child: Text(
                              filter,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : colors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// LIST
                  Expanded(
                    child: ListView.builder(
                      itemCount: provider.filteredEnquiries.length,
                      itemBuilder: (context, index) {
                        return EnquiryCard(
                          enquiry: provider.filteredEnquiries[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
