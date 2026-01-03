import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:anand_dev/providers/booking_provider.dart';
import 'package:anand_dev/app/theme/theme_provider.dart';
import 'package:anand_dev/screens/temple_detail_screen.dart';
import 'package:intl/intl.dart';

class TripDetailScreen extends StatelessWidget {
  final String tripId;

  const TripDetailScreen({super.key, required this.tripId});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<BookingProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final backgroundColor = themeProvider.backgroundColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    final trip = bookingProvider.getTripById(tripId);

    if (trip == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Trip Details'),
        ),
        body: const Center(
          child: Text('Trip not found'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Trip Details'),
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Temple Header
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TempleDetailScreen(
                            templeId: trip.templeId,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              trip.templeImage,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  trip.templeName,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: onSurfaceColor,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      size: 16,
                                      color: onSurfaceColor.withOpacity(0.6),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        trip.location,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: onSurfaceColor.withOpacity(0.6),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: trip.statusColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    trip.statusText,
                                    style: TextStyle(
                                      color: trip.statusColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Booking Details
                  Text(
                    'Booking Details',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: onSurfaceColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailCard(
                    surfaceColor: surfaceColor,
                    onSurfaceColor: onSurfaceColor,
                    children: [
                      _buildDetailRow(
                        label: 'Booking ID',
                        value: trip.bookingId,
                        onSurfaceColor: onSurfaceColor,
                      ),
                      _buildDetailRow(
                        label: 'Booking Date',
                        value: trip.formattedBookingDate,
                        onSurfaceColor: onSurfaceColor,
                      ),
                      _buildDetailRow(
                        label: 'Time Slot',
                        value: trip.timeSlot,
                        onSurfaceColor: onSurfaceColor,
                      ),
                      if (trip.visitDate != null)
                        _buildDetailRow(
                          label: 'Visit Date',
                          value: trip.formattedVisitDate,
                          onSurfaceColor: onSurfaceColor,
                        ),
                      if (trip.cancelledAt != null)
                        _buildDetailRow(
                          label: 'Cancelled On',
                          value: DateFormat('MMM dd, yyyy').format(
                              trip.cancelledAt!),
                          onSurfaceColor: onSurfaceColor,
                        ),
                      if (trip.cancellationReason != null)
                        _buildDetailRow(
                          label: 'Cancellation Reason',
                          value: trip.cancellationReason!,
                          onSurfaceColor: onSurfaceColor,
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Devotee Details
                  Text(
                    'Devotee Details',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: onSurfaceColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailCard(
                    surfaceColor: surfaceColor,
                    onSurfaceColor: onSurfaceColor,
                    children: [
                      for (final devotee in trip.devoteeDetails)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: primaryColor.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.person_outline,
                                    size: 16,
                                    color: primaryColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      devotee['name'] as String,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: onSurfaceColor,
                                      ),
                                    ),
                                    Text(
                                      'Age: ${devotee['age']}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: onSurfaceColor.withOpacity(0.6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Add-ons
                  if (trip.addOns.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Add-ons & Services',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: onSurfaceColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: trip.addOns.map((addOn) {
                            return Chip(
                              label: Text(
                                addOn,
                                style: TextStyle(fontSize: 12),
                              ),
                              backgroundColor: primaryColor.withOpacity(0.1),
                              labelStyle: TextStyle(
                                color: primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),

                  // Payment Summary
                  Text(
                    'Payment Summary',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: onSurfaceColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailCard(
                    surfaceColor: surfaceColor,
                    onSurfaceColor: onSurfaceColor,
                    children: [
                      _buildPaymentRow(
                        label: 'Base Fare',
                        value: '₹${trip.totalAmount}',
                        onSurfaceColor: onSurfaceColor,
                      ),
                      _buildPaymentRow(
                        label: 'Number of Persons',
                        value: '${trip.numberOfPersons}',
                        onSurfaceColor: onSurfaceColor,
                      ),
                      const Divider(height: 24),
                      _buildPaymentRow(
                        label: 'Total Amount',
                        value: '₹${trip.totalAmount}',
                        onSurfaceColor: onSurfaceColor,
                        isTotal: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Action Buttons
                  if (trip.status == TripStatus.upcoming)
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Download ticket
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Download Ticket'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              // Cancel trip
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.red),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Cancel Trip',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required Color surfaceColor,
    required Color onSurfaceColor,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    required Color onSurfaceColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: onSurfaceColor.withOpacity(0.7),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: onSurfaceColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentRow({
    required String label,
    required String value,
    required Color onSurfaceColor,
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
              color: onSurfaceColor,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
              color: isTotal ? Colors.deepOrange : onSurfaceColor,
            ),
          ),
        ],
      ),
    );
  }
}