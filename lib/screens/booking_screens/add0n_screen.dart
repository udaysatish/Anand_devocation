import 'package:anand_dev/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme/theme_provider.dart';
import '../../models/booking_model.dart';
import '../../providers/dummy_booking_provider.dart';

class AddOnsScreen extends StatelessWidget {
  const AddOnsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<DummyBookingProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    final availableAddOns = bookingProvider.availableAddOns;

    // Group add-ons by type
    final accommodationAddOns = availableAddOns
        .where((addOn) => addOn.type == AddOnType.accommodation)
        .toList();
    final travelAddOns = availableAddOns
        .where((addOn) => addOn.type == AddOnType.travel)
        .toList();
    final poojaAddOns = availableAddOns
        .where((addOn) => addOn.type == AddOnType.specialPooja)
        .toList();

    return Scaffold(
      backgroundColor: themeProvider.backgroundColor,
      appBar: AppBar(
        title: const Text('Select Add-ons'),
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // Accommodation Section
                  _buildAddOnSection(
                    title: 'Accommodation',
                    icon: '🏨',
                    addOns: accommodationAddOns,
                    bookingProvider: bookingProvider,
                    primaryColor: primaryColor,
                    surfaceColor: surfaceColor,
                    onSurfaceColor: onSurfaceColor,
                  ),
                  const SizedBox(height: 24),

                  // Travel Section
                  _buildAddOnSection(
                    title: 'Travel & Transport',
                    icon: '🚗',
                    addOns: travelAddOns,
                    bookingProvider: bookingProvider,
                    primaryColor: primaryColor,
                    surfaceColor: surfaceColor,
                    onSurfaceColor: onSurfaceColor,
                  ),
                  const SizedBox(height: 24),

                  // Special Pooja Section
                  _buildAddOnSection(
                    title: 'Special Pooja & Services',
                    icon: '🕉️',
                    addOns: poojaAddOns,
                    bookingProvider: bookingProvider,
                    primaryColor: primaryColor,
                    surfaceColor: surfaceColor,
                    onSurfaceColor: onSurfaceColor,
                  ),
                  const SizedBox(height: 24),

                  // Selected Add-ons Summary
                  if (bookingProvider.selectedAddOns.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: primaryColor.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Selected Add-ons',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: onSurfaceColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...bookingProvider.selectedAddOns
                              .map((addOn) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            addOn.title,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: onSurfaceColor,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '₹${addOn.price}',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                          const SizedBox(height: 8),
                          Divider(color: onSurfaceColor.withOpacity(0.2)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total Add-ons',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: onSurfaceColor,
                                ),
                              ),
                              Text(
                                '₹${bookingProvider.bookingSummary.addOnsTotal}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            // Continue Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.paymentSummary,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Continue to Payment Summary',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddOnSection({
    required String title,
    required String icon,
    required List<AddOnItem> addOns,
    required DummyBookingProvider bookingProvider,
    required Color primaryColor,
    required Color surfaceColor,
    required Color onSurfaceColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              icon,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: onSurfaceColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...addOns.map((addOn) {
          final index = bookingProvider.availableAddOns.indexOf(addOn);
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Card(
              color: surfaceColor,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  bookingProvider.toggleAddOn(index);
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: addOn.isSelected
                              ? primaryColor.withOpacity(0.1)
                              : onSurfaceColor.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            addOn.icon,
                            style: const TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    addOn.title,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: onSurfaceColor,
                                    ),
                                  ),
                                ),
                                Text(
                                  '₹${addOn.price}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: primaryColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              addOn.description,
                              style: TextStyle(
                                fontSize: 14,
                                color: onSurfaceColor.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: addOn.isSelected
                                ? primaryColor
                                : onSurfaceColor.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: addOn.isSelected
                            ? Center(
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: primaryColor,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
