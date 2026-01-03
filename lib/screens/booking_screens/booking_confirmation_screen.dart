import 'package:anand_dev/providers/booking_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:screenshot/screenshot.dart';
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import '../../app/theme/theme_provider.dart';
import '../../models/booking_model.dart';
import '../../models/temple_model.dart';
import '../../providers/temple_provider.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final String? bookingId;
  final Booking? bookingData;
  final BookingTrip? tripData;

  const BookingConfirmationScreen({
    super.key,
    this.bookingId,
    this.bookingData,
    this.tripData,
  });

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();
  bool _isLoading = false;
  String _shareMessage = '';

  @override
  void initState() {
    super.initState();
    _generateShareMessage();
  }

  void _generateShareMessage() {
    final bookingData = widget.bookingData;
    final tripData = widget.tripData;

    if (bookingData != null) {
      _shareMessage = '''
🎫 Booking Confirmed!

📍 Temple: ${bookingData.templeName}
📅 Date: ${DateFormat('MMM dd, yyyy').format(bookingData.date)}
⏰ Time: ${bookingData.timeSlot}
👥 Persons: ${bookingData.numberOfPersons}
💰 Amount: ₹${bookingData.amount}
📋 ID: ${bookingData.id}

Booked via Anand Devotion App 🙏''';
    } else if (tripData != null) {
      _shareMessage = '''
🎫 Trip Booking Confirmed!

📍 Temple: ${tripData.templeName}
📅 Date: ${tripData.formattedBookingDate}
⏰ Time: ${tripData.timeSlot}
👥 Persons: ${tripData.numberOfPersons}
💰 Amount: ₹${tripData.totalAmount}
📋 ID: ${tripData.bookingId}

Booked via Anand Devotion App 🙏''';
    }
  }

  Future<void> _downloadReceipt() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final image = await _screenshotController.capture();
      if (image == null) return;

      final directory = await getApplicationDocumentsDirectory();
      final fileName =
          'Receipt_${widget.bookingData?.id ?? widget.tripData?.bookingId ?? DateTime.now().millisecondsSinceEpoch}.png';
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);

      await file.writeAsBytes(image);

      // Share the file
      await Share.shareXFiles([XFile(filePath)],
          text: 'My Temple Booking Receipt');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Receipt downloaded successfully'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _shareBooking() async {
    try {
      await Share.share(_shareMessage);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sharing: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildReceiptContent() {
    final bookingProvider = Provider.of<BookingProvider>(context);
    final templeProvider = Provider.of<TempleProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final backgroundColor = themeProvider.backgroundColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    // Get booking data
    Booking? booking;
    BookingTrip? trip;
    Temple? temple;

    if (widget.bookingData != null) {
      booking = widget.bookingData;
      temple = templeProvider.getTempleById(booking!.templeId);
    } else if (widget.tripData != null) {
      trip = widget.tripData;
      temple = templeProvider.getTempleById(trip!.templeId);
    } else if (widget.bookingId != null) {
      try {
        booking = bookingProvider.bookings.firstWhere(
          (b) => b.id == widget.bookingId,
        );
        temple = templeProvider.getTempleById(booking.templeId);
      } catch (e) {
        try {
          trip = bookingProvider.trips.firstWhere(
            (t) => t.bookingId == widget.bookingId,
          );
          temple = templeProvider.getTempleById(trip.templeId);
        } catch (e) {
          throw Exception('Booking not found');
        }
      }
    }

    if (temple == null && booking == null && trip == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: onSurfaceColor.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Booking not found',
              style: TextStyle(
                fontSize: 18,
                color: onSurfaceColor,
              ),
            ),
          ],
        ),
      );
    }

    final bookingId = booking?.id ?? trip?.bookingId ?? 'N/A';
    final templeName =
        booking?.templeName ?? trip?.templeName ?? 'Unknown Temple';
    final date = booking?.date ?? trip?.bookingDate ?? DateTime.now();
    final timeSlot = booking?.timeSlot ?? trip?.timeSlot ?? 'N/A';
    final persons = booking?.numberOfPersons ?? trip?.numberOfPersons ?? 0;
    final amount = booking?.amount ?? trip?.totalAmount ?? 0.0;
    final qrData = bookingId;

    return Screenshot(
      controller: _screenshotController,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header with Logo
            Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.temple_buddhist_rounded,
                    size: 32,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Anand Devotion',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: onSurfaceColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Booking Confirmation',
                  style: TextStyle(
                    fontSize: 14,
                    color: onSurfaceColor.withOpacity(0.7),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Divider(color: onSurfaceColor.withOpacity(0.2)),
            const SizedBox(height: 24),

            // Booking Details
            _buildDetailRow(
              label: 'Booking ID',
              value: bookingId,
              isHighlighted: true,
              onSurfaceColor: onSurfaceColor,
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              label: 'Temple',
              value: templeName,
              onSurfaceColor: onSurfaceColor,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildDetailRow(
                    label: 'Date',
                    value: DateFormat('MMM dd, yyyy').format(date),
                    onSurfaceColor: onSurfaceColor,
                  ),
                ),
                Expanded(
                  child: _buildDetailRow(
                    label: 'Time',
                    value: timeSlot,
                    onSurfaceColor: onSurfaceColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              label: 'Number of Persons',
              value: '$persons Person${persons > 1 ? 's' : ''}',
              onSurfaceColor: onSurfaceColor,
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              label: 'Amount Paid',
              value: '₹$amount',
              isAmount: true,
              onSurfaceColor: onSurfaceColor,
            ),
            const SizedBox(height: 24),
            Divider(color: onSurfaceColor.withOpacity(0.2)),
            const SizedBox(height: 24),

            // QR Code
            Text(
              'Scan for Verification',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: onSurfaceColor,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: SfBarcodeGenerator(
                value: qrData,
                symbology: QRCode(),
                showValue: true,
                backgroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              qrData,
              style: TextStyle(
                fontSize: 12,
                color: onSurfaceColor.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Terms and Conditions
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: onSurfaceColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Important Notes:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: onSurfaceColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildNoteItem(
                    text: 'Carry valid ID proof for entry verification',
                    onSurfaceColor: onSurfaceColor,
                  ),
                  _buildNoteItem(
                    text: 'Arrive 30 minutes before your time slot',
                    onSurfaceColor: onSurfaceColor,
                  ),
                  _buildNoteItem(
                    text: 'Traditional attire is recommended',
                    onSurfaceColor: onSurfaceColor,
                  ),
                  _buildNoteItem(
                    text: 'Show this QR code at the temple entrance',
                    onSurfaceColor: onSurfaceColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Footer
            Text(
              'Thank you for booking with Anand Devotion',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: onSurfaceColor.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              'For support: support@ananddevotion.com',
              style: TextStyle(
                fontSize: 12,
                color: onSurfaceColor.withOpacity(0.5),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    required Color onSurfaceColor,
    bool isHighlighted = false,
    bool isAmount = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: onSurfaceColor.withOpacity(0.6),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: isAmount ? 20 : 16,
            fontWeight: isAmount ? FontWeight.w700 : FontWeight.w600,
            color: isAmount ? Colors.green : onSurfaceColor,
          ),
        ),
      ],
    );
  }

  Widget _buildNoteItem({
    required String text,
    required Color onSurfaceColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: Colors.green,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: onSurfaceColor.withOpacity(0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final backgroundColor = themeProvider.backgroundColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Booking Confirmation'),
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _shareBooking,
            icon: const Icon(Icons.share_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Success Message
              Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.green.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Confirmed!',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: onSurfaceColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Your booking has been successfully confirmed',
                            style: TextStyle(
                              fontSize: 14,
                              color: onSurfaceColor.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Receipt Card
              _buildReceiptContent(),
              const SizedBox(height: 24),

              // Action Buttons
              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: CircularProgressIndicator(),
                )
              else
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _downloadReceipt,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.download_rounded),
                        label: const Text(
                          'Download Receipt',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: BorderSide(color: primaryColor),
                        ),
                        icon: Icon(Icons.home_rounded, color: primaryColor),
                        label: Text(
                          'Back to Home',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
