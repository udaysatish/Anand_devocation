import 'package:anand_dev/screens/trips/trip_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:anand_dev/providers/booking_provider.dart';
import 'package:anand_dev/providers/temple_provider.dart';
import 'package:anand_dev/app/theme/theme_provider.dart';

import 'package:anand_dev/screens/temple_detail_screen.dart';

import 'package:intl/intl.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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

    final upcomingTrips = bookingProvider.upcomingTrips;
    final completedTrips = bookingProvider.completedTrips;
    final cancelledTrips = bookingProvider.cancelledTrips;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              floating: true,
              snap: true,
              expandedHeight: 140,
              backgroundColor: surfaceColor,
              surfaceTintColor: surfaceColor,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
                title: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Trips',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: onSurfaceColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Manage your temple visits',
                      style: textTheme.bodyMedium?.copyWith(
                        color: onSurfaceColor.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPersistentHeader(
              delegate: _TabBarDelegate(
                tabController: _tabController,
                primaryColor: primaryColor,
                onSurfaceColor: onSurfaceColor,
              ),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            // Upcoming Tab
            _buildTripsList(
              trips: upcomingTrips,
              emptyMessage: 'No upcoming trips',
              emptyDescription: 'Your upcoming temple visits will appear here',
              icon: Icons.upcoming_outlined,
              context: context,
              themeProvider: themeProvider,
            ),

            // Completed Tab
            _buildTripsList(
              trips: completedTrips,
              emptyMessage: 'No completed trips',
              emptyDescription: 'Your completed temple visits will appear here',
              icon: Icons.check_circle_outline,
              context: context,
              themeProvider: themeProvider,
            ),

            // Cancelled Tab
            _buildTripsList(
              trips: cancelledTrips,
              emptyMessage: 'No cancelled trips',
              emptyDescription: 'Your cancelled temple visits will appear here',
              icon: Icons.cancel_outlined,
              context: context,
              themeProvider: themeProvider,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTripsList({
    required List<BookingTrip> trips,
    required String emptyMessage,
    required String emptyDescription,
    required IconData icon,
    required BuildContext context,
    required ThemeProvider themeProvider,
  }) {
    if (trips.isEmpty) {
      return _buildEmptyState(
        message: emptyMessage,
        description: emptyDescription,
        icon: icon,
        themeProvider: themeProvider,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final trip = trips[index];
        return _buildTripCard(
          trip: trip,
          context: context,
          themeProvider: themeProvider,
          index: index,
        );
      },
    );
  }

  Widget _buildTripCard({
    required BookingTrip trip,
    required BuildContext context,
    required ThemeProvider themeProvider,
    required int index,
  }) {
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        children: [
          // Header with Status
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: trip.statusColor.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: trip.statusColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        trip.statusIcon,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trip.statusText,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: trip.statusColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Booking ID: ${trip.bookingId}',
                          style: TextStyle(
                            fontSize: 12,
                            color: onSurfaceColor.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  trip.formattedBookingDate,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: onSurfaceColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

          // Temple Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Temple Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        trip.templeImage,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            width: 80,
                            height: 80,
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
                            width: 80,
                            height: 80,
                            color: onSurfaceColor.withOpacity(0.05),
                            child: Center(
                              child: Icon(
                                Icons.temple_buddhist_rounded,
                                size: 40,
                                color: onSurfaceColor.withOpacity(0.3),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Temple Info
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
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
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
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time_outlined,
                                size: 16,
                                color: onSurfaceColor.withOpacity(0.6),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                trip.timeSlot,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: onSurfaceColor.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Devotee and Amount Info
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
                            'Devotees',
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurfaceColor.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${trip.numberOfPersons} Person${trip.numberOfPersons > 1 ? 's' : ''}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: onSurfaceColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Amount',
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
                                  ? Colors.green
                                  : primaryColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Visit Date',
                            style: TextStyle(
                              fontSize: 12,
                              color: onSurfaceColor.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            trip.visitDate != null
                                ? DateFormat('MMM dd').format(trip.visitDate!)
                                : 'Upcoming',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: trip.visitDate != null
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TripDetailScreen(
                                tripId: trip.id,
                              ),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: onSurfaceColor.withOpacity(0.3),
                          ),
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'View Details',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: onSurfaceColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (trip.status == TripStatus.upcoming)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _showCancelDialog(context, trip.id);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    if (trip.status == TripStatus.upcoming)
                      const SizedBox(width: 12),
                    if (trip.status == TripStatus.upcoming)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // Download ticket
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Ticket',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required String message,
    required String description,
    required IconData icon,
    required ThemeProvider themeProvider,
  }) {
    final onSurfaceColor = themeProvider.onSurfaceColor;

    return Center(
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
              message,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: onSurfaceColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              description,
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
                onPressed: () {
                  // Navigate to temples listing
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Explore Temples',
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

  void _showCancelDialog(BuildContext context, String tripId) {
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);
    final onSurfaceColor = Theme.of(context).colorScheme.onSurface;

    showDialog(
      context: context,
      builder: (context) {
        String cancellationReason = '';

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
                'Are you sure you want to cancel this trip? This action cannot be undone.',
              ),
              const SizedBox(height: 16),
              Text(
                'Reason for cancellation (optional):',
                style: TextStyle(
                  fontSize: 14,
                  color: onSurfaceColor.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                onChanged: (value) => cancellationReason = value,
                decoration: InputDecoration(
                  hintText: 'e.g., Change of plans, travel issues...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                maxLines: 2,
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
                bookingProvider.cancelTrip(tripId, cancellationReason);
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

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabController tabController;
  final Color primaryColor;
  final Color onSurfaceColor;

  _TabBarDelegate({
    required this.tabController,
    required this.primaryColor,
    required this.onSurfaceColor,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: TabBar(
        controller: tabController,
        indicatorColor: primaryColor,
        labelColor: primaryColor,
        unselectedLabelColor: onSurfaceColor.withOpacity(0.6),
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        tabs: const [
          Tab(text: 'Upcoming'),
          Tab(text: 'Completed'),
          Tab(text: 'Cancelled'),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 48;

  @override
  double get minExtent => 48;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}