import 'package:anand_dev/providers/bookings/booknow_provider.dart';
import 'package:anand_dev/screens/temple_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:anand_dev/providers/temple_provider.dart';
import 'package:anand_dev/providers/booking_provider.dart';
import 'package:anand_dev/models/temple_model.dart';
import 'package:provider/provider.dart';

class BookNowScreen extends StatefulWidget {
  final String templeId;
  final String darshanOptionId;
  final DateTime selectedDate;
  final bool includeHotelStay;
  final int tripDays;
  final HotelOption? hotelOption;

  const BookNowScreen({
    super.key,
    required this.templeId,
    required this.darshanOptionId,
    required this.selectedDate,
    this.includeHotelStay = false,
    this.tripDays = 1,
    this.hotelOption,
  });

  @override
  State<BookNowScreen> createState() => _BookNowScreenState();
}

class _BookNowScreenState extends State<BookNowScreen> {
  int _numberOfPersons = 1;
  String? _specialRequests;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final backgroundColor = theme.colorScheme.background;

    final templeProvider = Provider.of<TempleProvider>(context);
    final temple = templeProvider.getTempleById(widget.templeId);

    if (temple == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Booking Error'),
        ),
        body: const Center(
          child: Text('Temple not found'),
        ),
      );
    }

    final darshanOption = temple.darshanOptions.firstWhere(
      (option) => option.id == widget.darshanOptionId,
      orElse: () => temple.darshanOptions.first,
    );

    // Calculate prices
    final darshanTotal = darshanOption.price;
    final hotelNightlyPrice = widget.hotelOption?.pricePerNight ?? 0;
    final hotelTotal =
        widget.includeHotelStay ? hotelNightlyPrice * widget.tripDays : 0;
    final totalAmount = (darshanTotal + hotelTotal) * _numberOfPersons;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Book Now',
          style: TextStyle(
            color: Colors.grey[800],
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Booking Summary Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                primaryColor.withOpacity(0.1),
                                primaryColor.withOpacity(0.05),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.temple_hindu_rounded,
                            color: primaryColor,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                temple.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF111827),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    size: 16,
                                    color: Colors.grey.shade600,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      temple.location,
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 14,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Darshan Details Section
                    const Text(
                      'Darshan Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF374151),
                      ),
                    ),
                    const SizedBox(height: 16),

                    _buildDetailRow(
                      icon: Icons.confirmation_number_rounded,
                      title: 'Darshan Type',
                      value: darshanOption.type,
                      color: primaryColor,
                    ),
                    const SizedBox(height: 14),
                    _buildDetailRow(
                      icon: Icons.calendar_today_rounded,
                      title: 'Darshan Date',
                      value: DateFormat('EEEE, MMMM d, yyyy')
                          .format(widget.selectedDate),
                      color: primaryColor,
                    ),
                    const SizedBox(height: 14),
                    _buildDetailRow(
                      icon: Icons.access_time_rounded,
                      title: 'Duration',
                      value: darshanOption.duration,
                      color: primaryColor,
                    ),
                    const SizedBox(height: 14),
                    _buildDetailRow(
                      icon: Icons.attach_money_rounded,
                      title: 'Price per person',
                      value: '₹${darshanOption.price.toInt()}',
                      color: primaryColor,
                    ),

                    // Hotel Stay Section
                    if (widget.includeHotelStay &&
                        widget.hotelOption != null) ...[
                      const SizedBox(height: 24),
                      Divider(
                        color: Colors.grey.shade300,
                        height: 1,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.green.shade100,
                                  Colors.green.shade50,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.hotel_rounded,
                              color: Colors.green.shade700,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Text(
                              'Hotel Stay Included',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildDetailRow(
                        icon: Icons.business_rounded,
                        title: 'Hotel',
                        value: widget.hotelOption!.name,
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(height: 14),
                      _buildDetailRow(
                        icon: Icons.calendar_month_rounded,
                        title: 'Stay Duration',
                        value:
                            '${widget.tripDays} ${widget.tripDays == 1 ? 'night' : 'nights'}',
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(height: 14),
                      _buildDetailRow(
                        icon: Icons.date_range_rounded,
                        title: 'Check-in / Check-out',
                        value:
                            '${DateFormat('MMM dd').format(widget.selectedDate)} - ${DateFormat('MMM dd, yyyy').format(widget.selectedDate.add(Duration(days: widget.tripDays)))}',
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(height: 14),
                      _buildDetailRow(
                        icon: Icons.location_on_rounded,
                        title: 'Distance from Temple',
                        value: widget.hotelOption!.distanceFromTemple,
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(height: 14),
                      _buildDetailRow(
                        icon: Icons.king_bed_rounded,
                        title: 'Price per night',
                        value: '₹${widget.hotelOption!.pricePerNight.toInt()}',
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(height: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Amenities:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            children: widget.hotelOption!.amenities
                                .map((amenity) => Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.green.shade50,
                                            Colors.green.shade100,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.green.shade200,
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            _getAmenityIcon(amenity),
                                            size: 14,
                                            color: Colors.green.shade700,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            amenity,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.green.shade800,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ))
                                .toList(),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Number of Persons Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Number of Persons',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select the number of people for this booking',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.people_rounded,
                                color: Colors.purple.shade700,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '$_numberOfPersons Person${_numberOfPersons > 1 ? 's' : ''}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: _numberOfPersons > 1
                                      ? () {
                                          setState(() {
                                            _numberOfPersons--;
                                          });
                                        }
                                      : null,
                                  icon: Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: _numberOfPersons > 1
                                          ? Colors.purple.shade50
                                          : Colors.grey.shade100,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.remove,
                                      size: 20,
                                      color: _numberOfPersons > 1
                                          ? Colors.purple.shade700
                                          : Colors.grey.shade400,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 40,
                                  alignment: Alignment.center,
                                  child: Text(
                                    '$_numberOfPersons',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: _numberOfPersons < 10
                                      ? () {
                                          setState(() {
                                            _numberOfPersons++;
                                          });
                                        }
                                      : null,
                                  icon: Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: _numberOfPersons < 10
                                          ? Colors.purple.shade50
                                          : Colors.grey.shade100,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      size: 20,
                                      color: _numberOfPersons < 10
                                          ? Colors.purple.shade700
                                          : Colors.grey.shade400,
                                    ),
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
              ),
            ),

            const SizedBox(height: 24),

            // Special Requests Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Special Requests',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Any special requirements or requests for your visit?',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: TextField(
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText:
                              'E.g., Wheelchair access, food preferences, special puja arrangements, etc.',
                          hintStyle: TextStyle(color: Colors.grey.shade500),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(16),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _specialRequests = value.isNotEmpty ? value : null;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Price Breakdown Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Price Breakdown',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Darshan Price
                    _buildPriceRow(
                      'Darshan (${darshanOption.type})',
                      '₹${(darshanTotal * _numberOfPersons).toInt()}',
                      '₹${darshanTotal.toInt()} × $_numberOfPersons',
                      Colors.blue.shade700,
                    ),

                    if (widget.includeHotelStay &&
                        widget.hotelOption != null) ...[
                      const SizedBox(height: 16),
                      _buildPriceRow(
                        'Hotel (${widget.hotelOption!.name})',
                        '₹${hotelTotal.toInt()}',
                        '₹${hotelNightlyPrice.toInt()} × ${widget.tripDays} ${widget.tripDays == 1 ? 'night' : 'nights'}',
                        Colors.green.shade700,
                      ),
                    ],

                    const SizedBox(height: 20),
                    Divider(
                      color: Colors.grey.shade300,
                      height: 1,
                    ),
                    const SizedBox(height: 20),

                    // Total Amount
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.purple.shade50,
                            Colors.purple.shade100.withOpacity(0.5),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Amount',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Inclusive of all taxes',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '₹${totalAmount.toInt()}',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7C3AED),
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

            // Terms and Conditions
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.info_rounded,
                          color: Colors.blue.shade700,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Important Information',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoItem('🎯 Darshan timings: 6:00 AM - 8:00 PM'),
                      _buildInfoItem(
                          '🏨 Hotel check-in: 2:00 PM, check-out: 12:00 PM'),
                      _buildInfoItem(
                          '📅 Cancellation policy: Free cancellation up to 24 hours before'),
                      _buildInfoItem(
                          '💳 Refunds processed within 5-7 business days'),
                      _buildInfoItem(
                          '🆔 Please carry valid ID proof for verification'),
                      _buildInfoItem(
                          '📝 Special requests subject to availability'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Amount',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${totalAmount.toInt()}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () => _confirmBooking(
                            context: context,
                            temple: temple,
                            darshanOptionId: widget.darshanOptionId,
                            darshanPrice: darshanTotal,
                            selectedDate: widget.selectedDate,
                            includeHotelStay: widget.includeHotelStay,
                            tripDays: widget.tripDays,
                            hotelOptionId: widget.hotelOption?.id,
                            hotelPrice: hotelTotal.toDouble(),
                            totalAmount: totalAmount,
                            numberOfPersons: _numberOfPersons,
                            specialRequests: _specialRequests,
                          ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7C3AED),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                    shadowColor: const Color(0xFF7C3AED).withOpacity(0.3),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: Colors.white,
                          ),
                        )
                      : const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.lock_rounded, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Confirm Booking',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'By confirming, you agree to our Terms & Conditions',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(
      String label, String amount, String calculation, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              calculation,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getAmenityIcon(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'wifi':
        return Icons.wifi;
      case 'breakfast':
        return Icons.restaurant;
      case 'parking':
        return Icons.local_parking;
      case 'ac':
        return Icons.ac_unit;
      case 'tv':
        return Icons.tv;
      case 'laundry':
        return Icons.local_laundry_service;
      case 'swimming pool':
        return Icons.pool;
      case 'gym':
        return Icons.fitness_center;
      default:
        return Icons.check_circle;
    }
  }

  Future<void> _confirmBooking({
    required BuildContext context,
    required Temple temple,
    required String darshanOptionId,
    required double darshanPrice,
    required DateTime selectedDate,
    required bool includeHotelStay,
    required int tripDays,
    required String? hotelOptionId,
    required double hotelPrice,
    required double totalAmount,
    required int numberOfPersons,
    required String? specialRequests,
  }) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final bookingProvider =
          Provider.of<BookingNowProvider>(context, listen: false);

      final darshanOption = temple.darshanOptions.firstWhere(
        (option) => option.id == darshanOptionId,
      );

      // Create booking
      final bookingId = bookingProvider.createNewBooking(
        templeId: temple.id,
        templeName: temple.name,
        // templeLocation: temple.location,
        darshanOptionId: darshanOptionId,
        darshanType: darshanOption.type,
        date: selectedDate,
        numberOfPersons: numberOfPersons,
        amount: totalAmount,
        // includeHotelStay: includeHotelStay,
        // hotelOptionId: hotelOptionId,
        // hotelOptionName: includeHotelStay ? widget.hotelOption?.name : null,
        // tripDays: tripDays,
        // specialRequests: specialRequests,
        // status: 'confirmed',
      );

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Booking Confirmed Successfully!'),
            ],
          ),
          backgroundColor: const Color(0xFF10B981),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // Navigate to booking confirmation
      await Future.delayed(const Duration(milliseconds: 1500));
      if (context.mounted) {
        context.goNamed('bookingConfirmation', extra: {
          // 'bookingId': bookingId,
          'templeName': temple.name,
          'totalAmount': totalAmount,
        });
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Booking failed: ${e.toString()}'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
