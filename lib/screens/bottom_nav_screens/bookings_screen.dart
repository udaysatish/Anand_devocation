import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:anand_dev/providers/booking_provider.dart';
import 'package:anand_dev/providers/temple_provider.dart';
import 'package:anand_dev/app/theme/theme_provider.dart';
import 'package:anand_dev/screens/temple_detail_screen.dart';
import 'package:anand_dev/models/booking_model.dart';

import '../booking_screens/booking_confirmation_screen.dart';

class DevocationBookingScreen extends StatefulWidget {
  const DevocationBookingScreen({super.key});

  @override
  State<DevocationBookingScreen> createState() =>
      _DevocationBookingScreenState();
}

class _DevocationBookingScreenState extends State<DevocationBookingScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<BookingProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final backgroundColor = themeProvider.backgroundColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;
    final textTheme = theme.textTheme;

    // Get filtered bookings
    final upcomingBookings =
        bookingProvider.bookings.where((b) => b.isUpcoming).toList();
    final completedBookings =
        bookingProvider.bookings.where((b) => b.isCompleted).toList();
    final cancelledBookings =
        bookingProvider.bookings.where((b) => b.isCancelled).toList();

    // Get trip bookings
    final upcomingTrips = bookingProvider.upcomingTrips;
    final completedTrips = bookingProvider.completedTrips;
    final cancelledTrips = bookingProvider.cancelledTrips;

    // Combined counts
    final upcomingCount = upcomingBookings.length + upcomingTrips.length;
    final completedCount = completedBookings.length + completedTrips.length;
    final cancelledCount = cancelledBookings.length + cancelledTrips.length;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            snap: true,
            expandedHeight: 180,
            backgroundColor: surfaceColor,
            surfaceTintColor: surfaceColor,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Bookings',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: onSurfaceColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your spiritual journey bookings',
                    style: textTheme.bodyMedium?.copyWith(
                      color: onSurfaceColor.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  // Filter or search
                },
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: onSurfaceColor.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.filter_list_rounded,
                    size: 22,
                    color: onSurfaceColor.withOpacity(0.7),
                  ),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Container(
              color: surfaceColor,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    _buildStatCard(
                      count: upcomingCount,
                      label: 'Upcoming',
                      color: const Color(0xFF3B82F6),
                      onSurfaceColor: onSurfaceColor,
                      isSelected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                    const SizedBox(width: 8),
                    _buildStatCard(
                      count: completedCount,
                      label: 'Completed',
                      color: const Color(0xFF10B981),
                      onSurfaceColor: onSurfaceColor,
                      isSelected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                    const SizedBox(width: 8),
                    _buildStatCard(
                      count: cancelledCount,
                      label: 'Cancelled',
                      color: const Color(0xFFEF4444),
                      onSurfaceColor: onSurfaceColor,
                      isSelected: _selectedTab == 2,
                      onTap: () => setState(() => _selectedTab = 2),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_selectedTab == 0 && upcomingCount == 0)
            _buildEmptyState(
              title: 'No Upcoming Devocation',
              message: 'You don\'t have any upcoming temple visits',
              icon: Icons.upcoming_outlined,
              buttonText: 'Book Darshan',
              onPressed: () {
                // Navigate to temples listing
              },
              themeProvider: themeProvider,
            )
          else if (_selectedTab == 1 && completedCount == 0)
            _buildEmptyState(
              title: 'No Completed Devocation',
              message: 'Your completed temple visits will appear here',
              icon: Icons.check_circle_outline,
              buttonText: 'Explore Temples',
              onPressed: () {
                // Navigate to temples listing
              },
              themeProvider: themeProvider,
            )
          else if (_selectedTab == 2 && cancelledCount == 0)
            _buildEmptyState(
              title: 'No Cancelled Devocation',
              message: 'Your cancelled temple visits will appear here',
              icon: Icons.cancel_outlined,
              buttonText: 'Book New Darshan',
              onPressed: () {
                // Navigate to temples listing
              },
              themeProvider: themeProvider,
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (_selectedTab == 0) {
                    final allUpcoming = [...upcomingBookings, ...upcomingTrips];
                    if (index >= allUpcoming.length) return null;

                    final item = allUpcoming[index];
                    if (item is Booking) {
                      return _buildBookingCard(
                        booking: item,
                        context: context,
                        themeProvider: themeProvider,
                        bookingProvider: bookingProvider,
                      );
                    } else if (item is BookingTrip) {
                      return _buildTripCard(
                        trip: item,
                        context: context,
                        themeProvider: themeProvider,
                        bookingProvider: bookingProvider,
                      );
                    }
                  } else if (_selectedTab == 1) {
                    final allCompleted = [
                      ...completedBookings,
                      ...completedTrips
                    ];
                    if (index >= allCompleted.length) return null;

                    final item = allCompleted[index];
                    if (item is Booking) {
                      return _buildBookingCard(
                        booking: item,
                        context: context,
                        themeProvider: themeProvider,
                        bookingProvider: bookingProvider,
                      );
                    } else if (item is BookingTrip) {
                      return _buildTripCard(
                        trip: item,
                        context: context,
                        themeProvider: themeProvider,
                        bookingProvider: bookingProvider,
                      );
                    }
                  } else if (_selectedTab == 2) {
                    final allCancelled = [
                      ...cancelledBookings,
                      ...cancelledTrips
                    ];
                    if (index >= allCancelled.length) return null;

                    final item = allCancelled[index];
                    if (item is Booking) {
                      return _buildBookingCard(
                        booking: item,
                        context: context,
                        themeProvider: themeProvider,
                        bookingProvider: bookingProvider,
                      );
                    } else if (item is BookingTrip) {
                      return _buildTripCard(
                        trip: item,
                        context: context,
                        themeProvider: themeProvider,
                        bookingProvider: bookingProvider,
                      );
                    }
                  }
                  return null;
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required int count,
    required String label,
    required Color color,
    required Color onSurfaceColor,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withOpacity(0.1)
                : onSurfaceColor.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: isSelected ? Border.all(color: color, width: 2) : null,
          ),
          child: Column(
            children: [
              Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? color : onSurfaceColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? color : onSurfaceColor.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookingCard({
    required Booking booking,
    required BuildContext context,
    required ThemeProvider themeProvider,
    required BookingProvider bookingProvider,
  }) {
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    Color statusColor;
    IconData statusIcon;
    String statusText;

    if (booking.isUpcoming) {
      statusColor = const Color(0xFF3B82F6);
      statusIcon = Icons.upcoming_outlined;
      statusText = 'Upcoming';
    } else if (booking.isCompleted) {
      statusColor = const Color(0xFF10B981);
      statusIcon = Icons.check_circle_outline;
      statusText = 'Completed';
    } else {
      statusColor = const Color(0xFFEF4444);
      statusIcon = Icons.cancel_outlined;
      statusText = 'Cancelled';
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Card(
        color: surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookingConfirmationScreen(
                  bookingData: booking,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            statusIcon,
                            size: 14,
                            color: statusColor,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            statusText,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'ID: ${booking.id.substring(0, 7)}',
                      style: TextStyle(
                        fontSize: 11,
                        color: onSurfaceColor.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Temple Name
                Text(
                  booking.templeName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: onSurfaceColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),

                // Date & Time
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: onSurfaceColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date',
                              style: TextStyle(
                                fontSize: 12,
                                color: onSurfaceColor.withOpacity(0.6),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              booking.formattedDate,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: onSurfaceColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: onSurfaceColor.withOpacity(0.2),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Time',
                              style: TextStyle(
                                fontSize: 12,
                                color: onSurfaceColor.withOpacity(0.6),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              booking.formattedTime,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: onSurfaceColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: onSurfaceColor.withOpacity(0.2),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Amount',
                              style: TextStyle(
                                fontSize: 12,
                                color: onSurfaceColor.withOpacity(0.6),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              booking.amount == 0
                                  ? 'Free'
                                  : '₹${booking.amount}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: booking.amount == 0
                                    ? const Color(0xFF10B981)
                                    : primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Action Buttons
                if (booking.isUpcoming)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _showCancelDialog(
                                context, booking.id, bookingProvider);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(
                            Icons.cancel_outlined,
                            size: 18,
                            color: Colors.red,
                          ),
                          label: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookingConfirmationScreen(
                                  bookingData: booking,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(
                            Icons.receipt_long_outlined,
                            size: 18,
                          ),
                          label: const Text(
                            'View Ticket',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingConfirmationScreen(
                              bookingData: booking,
                            ),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side:
                            BorderSide(color: onSurfaceColor.withOpacity(0.3)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: Icon(
                        Icons.receipt_long_outlined,
                        size: 18,
                        color: onSurfaceColor,
                      ),
                      label: Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: onSurfaceColor,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTripCard({
    required BookingTrip trip,
    required BuildContext context,
    required ThemeProvider themeProvider,
    required BookingProvider bookingProvider,
  }) {
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Card(
        color: surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookingConfirmationScreen(
                  tripData: trip,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: trip.statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            trip.statusIcon,
                            size: 14,
                            color: trip.statusColor,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            trip.statusText,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: trip.statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'ID: ${trip.bookingId}',
                      style: TextStyle(
                        fontSize: 11,
                        color: onSurfaceColor.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Temple Name and Image
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        trip.templeImage,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            width: 60,
                            height: 60,
                            color: onSurfaceColor.withOpacity(0.05),
                            child: Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                                strokeWidth: 2,
                                color: onSurfaceColor.withOpacity(0.3),
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 60,
                            height: 60,
                            color: onSurfaceColor.withOpacity(0.05),
                            child: Center(
                              child: Icon(
                                Icons.temple_buddhist_rounded,
                                size: 30,
                                color: onSurfaceColor.withOpacity(0.3),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            trip.templeName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: onSurfaceColor,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            trip.location,
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurfaceColor.withOpacity(0.6),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Booking Details
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: onSurfaceColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Date & Time',
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurfaceColor.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${trip.formattedBookingDate} • ${trip.timeSlot}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: onSurfaceColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Amount',
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurfaceColor.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            trip.totalAmount == 0
                                ? 'Free'
                                : '₹${trip.totalAmount}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: trip.totalAmount == 0
                                  ? const Color(0xFF10B981)
                                  : primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Devotees and Add-ons
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Chip(
                      label: Text(
                        '${trip.numberOfPersons} Person${trip.numberOfPersons > 1 ? 's' : ''}',
                        style: const TextStyle(fontSize: 11),
                      ),
                      backgroundColor: primaryColor.withOpacity(0.1),
                      labelStyle: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      visualDensity: VisualDensity.compact,
                    ),
                    ...trip.addOns.take(2).map((addOn) => Chip(
                          label: Text(
                            addOn,
                            style: const TextStyle(fontSize: 11),
                          ),
                          backgroundColor:
                              const Color(0xFF10B981).withOpacity(0.1),
                          labelStyle: const TextStyle(
                            color: Color(0xFF10B981),
                            fontWeight: FontWeight.w500,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          visualDensity: VisualDensity.compact,
                        )),
                  ],
                ),
                const SizedBox(height: 16),

                // Action Buttons
                if (trip.isUpcoming)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _showCancelTripDialog(
                                context, trip.id, bookingProvider);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(
                            Icons.cancel_outlined,
                            size: 18,
                            color: Colors.red,
                          ),
                          label: const Text(
                            'Cancel Trip',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookingConfirmationScreen(
                                  tripData: trip,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(
                            Icons.receipt_long_outlined,
                            size: 18,
                          ),
                          label: const Text(
                            'View Ticket',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingConfirmationScreen(
                              tripData: trip,
                            ),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side:
                            BorderSide(color: onSurfaceColor.withOpacity(0.3)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: Icon(
                        Icons.receipt_long_outlined,
                        size: 18,
                        color: onSurfaceColor,
                      ),
                      label: Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: onSurfaceColor,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState({
    required String title,
    required String message,
    required IconData icon,
    required String buttonText,
    required VoidCallback onPressed,
    required ThemeProvider themeProvider,
  }) {
    final onSurfaceColor = themeProvider.onSurfaceColor;
    final primaryColor = themeProvider.primaryColor;

    return SliverFillRemaining(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: onSurfaceColor.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 60,
                  color: onSurfaceColor.withOpacity(0.3),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: onSurfaceColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: onSurfaceColor.withOpacity(0.6),
                height: 1.6,
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  buttonText,
                  style: const TextStyle(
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

  void _showCancelDialog(
      BuildContext context, String bookingId, BookingProvider bookingProvider) {
    showDialog(
      context: context,
      builder: (context) {
        String reason = '';

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Cancel Booking',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Are you sure you want to cancel this booking?',
              ),
              const SizedBox(height: 16),
              const Text('Reason (optional):'),
              const SizedBox(height: 8),
              TextField(
                onChanged: (value) => reason = value,
                decoration: InputDecoration(
                  hintText: 'Change of plans, travel issues...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Go Back'),
            ),
            ElevatedButton(
              onPressed: () {
                bookingProvider.cancelBooking(bookingId);
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Booking cancelled successfully'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Cancel Booking'),
            ),
          ],
        );
      },
    );
  }

  void _showCancelTripDialog(
      BuildContext context, String tripId, BookingProvider bookingProvider) {
    showDialog(
      context: context,
      builder: (context) {
        String reason = '';

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Cancel Trip',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Are you sure you want to cancel this trip?',
              ),
              const SizedBox(height: 16),
              const Text('Reason (optional):'),
              const SizedBox(height: 8),
              TextField(
                onChanged: (value) => reason = value,
                decoration: InputDecoration(
                  hintText: 'Change of plans, travel issues...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Go Back'),
            ),
            ElevatedButton(
              onPressed: () {
                bookingProvider.cancelTrip(tripId, reason);
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Trip cancelled successfully'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Cancel Trip'),
            ),
          ],
        );
      },
    );
  }
}
