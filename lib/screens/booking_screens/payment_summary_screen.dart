// Update the PaymentSummaryScreen to accept parameters
import 'package:anand_dev/app/theme/theme_provider.dart';
import 'package:anand_dev/models/temple_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/dummy_booking_provider.dart';

class PaymentSummaryScreen extends StatefulWidget {
  final String? templeId;
  final String? templeName;
  final DarshanOption? darshanOption;
  final DateTime? selectedDate;
  final int? numberOfPersons;
  final double? totalAmount;

  const PaymentSummaryScreen({
    super.key,
    this.templeId,
    this.templeName,
    this.darshanOption,
    this.selectedDate,
    this.numberOfPersons,
    this.totalAmount,
  });

  @override
  State<PaymentSummaryScreen> createState() => _PaymentSummaryScreenState();
}

class _PaymentSummaryScreenState extends State<PaymentSummaryScreen> {
  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<DummyBookingProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    final bookingSummary = bookingProvider.bookingSummary;
    final selectedSlot = bookingProvider.selectedSlot;
    final devotees = bookingProvider.devotees;

    // Use passed parameters if available
    final bool hasDirectBooking = widget.templeName != null &&
        widget.darshanOption != null &&
        widget.selectedDate != null;

    return Scaffold(
      backgroundColor: themeProvider.backgroundColor,
      appBar: AppBar(
        title: const Text('Payment Summary'),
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
                  // Temple Booking Details Card (if direct booking)
                  if (hasDirectBooking)
                    Card(
                      color: surfaceColor,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.templeName!,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: onSurfaceColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.darshanOption!.type,
                              style: TextStyle(
                                fontSize: 16,
                                color: primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow(
                              label: 'Date',
                              value:
                                  '${widget.selectedDate!.day}/${widget.selectedDate!.month}/${widget.selectedDate!.year}',
                              onSurfaceColor: onSurfaceColor,
                            ),
                            _buildDetailRow(
                              label: 'Number of Persons',
                              value: widget.numberOfPersons?.toString() ?? '1',
                              onSurfaceColor: onSurfaceColor,
                            ),
                            _buildDetailRow(
                              label: 'Darshan Type',
                              value: widget.darshanOption!.type,
                              onSurfaceColor: onSurfaceColor,
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    // Original Booking Details Card
                    Card(
                      color: surfaceColor,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Booking Details',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: onSurfaceColor,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow(
                              label: 'Date',
                              value: selectedSlot != null
                                  ? '${selectedSlot.date.day}/${selectedSlot.date.month}/${selectedSlot.date.year}'
                                  : 'Not selected',
                              onSurfaceColor: onSurfaceColor,
                            ),
                            _buildDetailRow(
                              label: 'Time Slot',
                              value: selectedSlot?.timeSlot ?? 'Not selected',
                              onSurfaceColor: onSurfaceColor,
                            ),
                            _buildDetailRow(
                              label: 'Number of Devotees',
                              value: devotees.length.toString(),
                              onSurfaceColor: onSurfaceColor,
                            ),
                            _buildDetailRow(
                              label: 'Devotee Names',
                              value: devotees.map((d) => d.fullName).join(', '),
                              onSurfaceColor: onSurfaceColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),

                  // Fare Breakdown
                  Card(
                    color: surfaceColor,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fare Breakdown',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: onSurfaceColor,
                            ),
                          ),
                          const SizedBox(height: 16),
                          if (hasDirectBooking &&
                              widget.darshanOption != null &&
                              widget.numberOfPersons != null)
                            ..._buildDirectFareBreakdown(
                              widget.darshanOption!.price,
                              widget.numberOfPersons!,
                              widget.totalAmount ?? 0,
                              onSurfaceColor,
                              primaryColor,
                            )
                          else
                            ...bookingSummary.fareBreakdown.map((item) {
                              final isTotal = item['isTotal'] == true;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      item['label'] as String,
                                      style: TextStyle(
                                        fontSize: isTotal ? 16 : 14,
                                        fontWeight: isTotal
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        color: onSurfaceColor,
                                      ),
                                    ),
                                    Text(
                                      '₹${(item['amount'] as double).toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: isTotal ? 18 : 14,
                                        fontWeight: isTotal
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        color: isTotal
                                            ? primaryColor
                                            : onSurfaceColor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Terms & Conditions
                  Card(
                    color: surfaceColor,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Terms & Conditions',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: onSurfaceColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildTermItem(
                            text: 'Booking once confirmed cannot be cancelled',
                            onSurfaceColor: onSurfaceColor,
                          ),
                          _buildTermItem(
                            text:
                                'Devotees must arrive 30 minutes before slot time',
                            onSurfaceColor: onSurfaceColor,
                          ),
                          _buildTermItem(
                            text: 'ID proof mandatory for entry (if provided)',
                            onSurfaceColor: onSurfaceColor,
                          ),
                          _buildTermItem(
                            text: 'Dress code: Traditional attire preferred',
                            onSurfaceColor: onSurfaceColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Payment Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  _showPaymentDialog(context, bookingProvider);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.payment),
                    const SizedBox(width: 12),
                    Text(
                      hasDirectBooking && widget.totalAmount != null
                          ? 'Pay ₹${widget.totalAmount!.toStringAsFixed(2)}'
                          : 'Pay ₹${bookingSummary.totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDirectFareBreakdown(
    double pricePerPerson,
    int numberOfPersons,
    double totalAmount,
    Color onSurfaceColor,
    Color primaryColor,
  ) {
    final double baseAmount = pricePerPerson * numberOfPersons;
    final double convenienceFee = totalAmount - baseAmount;

    return [
      _buildFareRow(
        label: 'Darshan Fee (×$numberOfPersons)',
        amount: baseAmount,
        onSurfaceColor: onSurfaceColor,
        isTotal: false,
      ),
      _buildFareRow(
        label: 'Convenience Fee',
        amount: convenienceFee,
        onSurfaceColor: onSurfaceColor,
        isTotal: false,
      ),
      const SizedBox(height: 8),
      const Divider(),
      const SizedBox(height: 8),
      _buildFareRow(
        label: 'Total Amount',
        amount: totalAmount,
        onSurfaceColor: onSurfaceColor,
        isTotal: true,
        primaryColor: primaryColor,
      ),
    ];
  }

  Widget _buildFareRow({
    required String label,
    required double amount,
    required Color onSurfaceColor,
    bool isTotal = false,
    Color? primaryColor,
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
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: onSurfaceColor,
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color:
                  isTotal ? (primaryColor ?? onSurfaceColor) : onSurfaceColor,
            ),
          ),
        ],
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
                fontWeight: FontWeight.w500,
                color: onSurfaceColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermItem({
    required String text,
    required Color onSurfaceColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 16,
            color: Colors.green,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: onSurfaceColor.withOpacity(0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPaymentDialog(
    BuildContext context,
    DummyBookingProvider bookingProvider,
  ) async {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final primaryColor = themeProvider.primaryColor;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Processing Payment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Please wait while we process your payment...'),
          ],
        ),
      ),
    );

    final success = await bookingProvider.confirmBooking();

    Navigator.pop(context); // Close loading dialog

    if (success) {
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Booking Confirmed!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(
                Icons.check_circle,
                size: 64,
                color: Colors.green,
              ),
              SizedBox(height: 16),
              Text(
                'Your booking has been successfully confirmed.',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                'Booking details have been sent to your email.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Payment Failed'),
          content: const Text(
            'There was an error processing your payment. Please try again.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }
}
