import 'dart:async';

import 'package:anand_dev/screens/booking_search_form.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:anand_dev/routes/app_routes.dart';
import 'package:anand_dev/providers/auth_provider.dart';
import '../models/search_model_screen.dart';
import '../providers/festival_provider.dart';
import '../providers/pilgrimage_provider.dart';
import '../providers/temple_provider.dart';
import '../app/theme/theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late PageController _pageController;
  int _currentPage = 0;
  late Timer _timer;

  final List<Map<String, String>> _heroImages = [
    {
      'url':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsxJWEK6Z3TKQJ-yadTYKDn0-VA7mzan-NjA&s',
      'title': 'Varanasi Ghats',
      'subtitle': 'Spiritual cleansing on the banks of Ganges'
    },
    {
      'url':
          'https://media.istockphoto.com/id/1268716417/photo/misty-tirupathi.jpg?s=612x612&w=0&k=20&c=6tcFZEteaY9mOhZADzIRo8b8NmUqCEmsO6ZIgbfjGW0=',
      'title': 'Tirupati Balaji',
      'subtitle': 'Divine blessings at Venkateswara Temple'
    },
    {
      'url':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSB3JfJEoZz14A2S8qaMFDMDyN8tTZO4IX2dw&s',
      'title': 'Golden Temple',
      'subtitle': 'Experience the eternal peace and harmony'
    },
    {
      'url':
          'https://www.tripsavvy.com/thmb/CqvMyrnnVy5fNLFYTr5zW13s-XE=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/_DSC0713_Snapseed_Darkroom-819d0b229974460e8141622c4494e2ed.jpg',
      'title': 'Jagannath Temple',
      'subtitle': 'Sacred abode of Lord Jagannath in Puri'
    },
    {
      'url':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbjIoEDpbdG4UhZXhFl7TkKc7_wyCzCX5NTA&s',
      'title': 'Meenakshi Temple',
      'subtitle': 'Architectural marvel dedicated to Goddess Meenakshi'
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
    _startAutoScroll();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentPage < _heroImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final templeProvider = Provider.of<TempleProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final pilgProvider = Provider.of<PilgrimageProvider>(context);
    final festivalProvider = Provider.of<FestivalProvider>(context);

    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final backgroundColor = themeProvider.backgroundColor;

    final now = DateTime.now();
    final greeting = _getGreeting(now.hour);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(context, themeProvider),
      drawer: _buildDrawer(context, primaryColor),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Enhanced Search Header Section
              _buildSearchHeaderSection(
                greeting: greeting,
                userName: authProvider.userName,
                primaryColor: primaryColor,
              ),

              // Spiritual Journey Search Form
              const BookingSearchForm(),
              // _buildSpiritualSearchForm(primaryColor, context),

              // Promotional Banners
              _buildSpiritualBannerSection(primaryColor, context),

              // Featured Temples Section
              _buildSpiritualDestinationsSection(
                destinations: templeProvider.temples,
                title: 'Sacred Temples',
                subtitle: 'Divine abodes for spiritual seekers',
                context: context,
                primaryColor: primaryColor,
                type: 'temple',
              ),

              // Spiritual Categories Section
              _buildSpiritualCategoriesSection(primaryColor, context),

              // Pilgrimage Packages Section
              _buildSpiritualDestinationsSection(
                destinations: pilgProvider.packages,
                title: 'Pilgrimage Packages',
                subtitle: 'Curated spiritual journeys across India',
                context: context,
                primaryColor: primaryColor,
                type: 'pilgrimage',
              ),

              // Upcoming Festivals Section
              _buildSpiritualDestinationsSection(
                destinations: festivalProvider.festivals,
                title: 'Divine Festivals',
                subtitle: 'Sacred celebrations and rituals',
                context: context,
                primaryColor: primaryColor,
                type: 'festival',
              ),

              // Hero Section
              _buildHeroSection(primaryColor, context),

              // Spiritual Offers Section
              _buildSpiritualOffersSection(primaryColor, context),

              // Enhanced Call to Action Section
              _buildCallToActionSection(primaryColor, context),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchHeaderSection({
    required String greeting,
    required String? userName,
    required Color primaryColor,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            primaryColor.withOpacity(0.05),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.temple_buddhist_rounded,
                  color: primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$greeting, ${userName?.split(' ').first ?? 'Devotee'}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[900],
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Find your path to spiritual enlightenment',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, ThemeProvider themeProvider) {
    return AppBar(
      toolbarHeight: 68,
      backgroundColor: themeProvider.primaryColor,
      elevation: 2,
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded, color: Colors.white, size: 22),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      title: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.temple_buddhist_rounded, color: Colors.white, size: 20),
          SizedBox(width: 8),
          Text(
            'ANAND Devocation',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () => context.go(AppRoutes.profileScreen),
          // _showSignInModal(context),
          icon:
              const Icon(Icons.person_2_rounded, color: Colors.white, size: 20),
          tooltip: 'Sign In',
        ),
      ],
    );
  }

  Widget _buildSpiritualSearchForm(Color primaryColor, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Search Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.search, color: primaryColor, size: 20),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Plan Your Spiritual Journey',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Book temples, pilgrimages & spiritual stays',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Multi-search Tabs (like MakeMyTrip)
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildSearchTab(
                    icon: Icons.temple_buddhist,
                    label: 'Temples',
                    isActive: true,
                    primaryColor: primaryColor,
                    onTap: () => _openSearchModal(context, 'temple'),
                  ),
                ),
                Expanded(
                  child: _buildSearchTab(
                    icon: Icons.flight_takeoff,
                    label: 'Pilgrimage',
                    isActive: false,
                    primaryColor: primaryColor,
                    onTap: () => _openSearchModal(context, 'pilgrimage'),
                  ),
                ),
                Expanded(
                  child: _buildSearchTab(
                    icon: Icons.hotel,
                    label: 'Stays',
                    isActive: false,
                    primaryColor: primaryColor,
                    onTap: () => _openSearchModal(context, 'stays'),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Search Input Fields
          Column(
            children: [
              // From-To Row
              Row(
                children: [
                  Expanded(
                    child: _buildSearchField(
                      hintText: 'Enter city or temple',
                      prefixIcon: Icons.location_on_outlined,
                      primaryColor: primaryColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child:
                        Icon(Icons.swap_horiz, color: primaryColor, size: 20),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSearchField(
                      hintText: 'Enter destination',
                      prefixIcon: Icons.location_city_outlined,
                      primaryColor: primaryColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Dates Row
              Row(
                children: [
                  Expanded(
                    child: _buildDateField(
                      label: 'Departure',
                      primaryColor: primaryColor,
                      onTap: () => _showDatePicker(context, isDeparture: true),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildDateField(
                      label: 'Return',
                      primaryColor: primaryColor,
                      onTap: () => _showDatePicker(context, isDeparture: false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Travelers Row
              Row(
                children: [
                  Expanded(
                    child: _buildTravelerField(
                      label: 'Travelers & Rooms',
                      primaryColor: primaryColor,
                      onTap: () => _showTravelerSelector(context),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Search Button
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.search,
                          color: Colors.white, size: 24),
                      onPressed: () => _performSearch(context),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Quick Filters
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildQuickFilter('Weekend Getaway', primaryColor),
                const SizedBox(width: 8),
                _buildQuickFilter('Family Package', primaryColor),
                const SizedBox(width: 8),
                _buildQuickFilter('Spiritual Retreat', primaryColor),
                const SizedBox(width: 8),
                _buildQuickFilter('Festival Special', primaryColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchTab({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color primaryColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isActive ? primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? Colors.white : Colors.grey[600],
              size: 18,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: isActive ? Colors.white : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField({
    required String hintText,
    required IconData prefixIcon,
    required Color primaryColor,
  }) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(prefixIcon, color: Colors.grey[500], size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: hintText,
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required Color primaryColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              color: Colors.grey[500],
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    'Select Date',
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTravelerField({
    required String label,
    required Color primaryColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Icon(
              Icons.people_outline,
              color: Colors.grey[500],
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    '1 Traveler • 1 Room',
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickFilter(String text, Color primaryColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: primaryColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

// Helper methods for search functionality
  void _openSearchModal(BuildContext context, String type) {
    // You can show different modals based on type
    if (type == 'pilgrimage') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SearchModalScreen()),
      );
    } else {
      // For other types, you can create similar modal screens
      _showSpiritualModal(
          context,
          type == 'temple' ? 'Search Temples' : 'Search Spiritual Stays',
          'Search for ${type} options');
    }
  }

  Future<void> _showDatePicker(BuildContext context,
      {required bool isDeparture}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      // Handle selected date
      print('Selected ${isDeparture ? 'Departure' : 'Return'} date: $picked');
    }
  }

  void _showTravelerSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Travelers & Rooms',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Add your traveler selector UI here
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  void _performSearch(BuildContext context) {
    // Implement search logic
    print('Performing search...');
    // Navigate to search results
    // AppRoutes.push(context, AppRoutes.templeListing);
  }

  Widget _buildSpiritualActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color primaryColor,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: primaryColor, size: 24),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSpiritualBannerSection(
      Color primaryColor, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [primaryColor, primaryColor.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: 20,
              top: 20,
              child: Icon(
                Icons.temple_buddhist_rounded,
                color: Colors.white.withOpacity(0.2),
                size: 80,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Special Spiritual Offer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Get 25% off on complete pilgrimage packages',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => _showOfferModal(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('Explore Offers'),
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
    );
  }

  Widget _buildSpiritualDestinationsSection({
    required List<dynamic> destinations,
    required String title,
    required String subtitle,
    required BuildContext context,
    required Color primaryColor,
    required String type,
  }) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[900],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              TextButton.icon(
                onPressed: () => _navigateToSpiritualListing(context, type),
                icon: Icon(Icons.arrow_forward_ios,
                    size: 14, color: primaryColor),
                label: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: type == 'pilgrimage' ? 350 : 350,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: destinations.length,
            itemBuilder: (context, index) {
              final destination = destinations[index];
              return Container(
                width: type == 'pilgrimage' ? 300 : 280,
                margin: const EdgeInsets.only(right: 16),
                child: _buildSpiritualDestinationCard(
                  destination: destination,
                  onTap: () =>
                      _navigateToSpiritualDetails(context, destination, type),
                  primaryColor: primaryColor,
                  type: type,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSpiritualDestinationCard({
    required dynamic destination,
    required VoidCallback onTap,
    required Color primaryColor,
    required String type,
  }) {
    String title = '';
    String subtitle = '';
    String imageUrl = '';
    String location = '';
    // double price = 0;
    int days = 0;
    String id = ''; // Add this

    if (type == 'temple') {
      title = destination.name;
      subtitle = destination.description ?? '';
      imageUrl = destination.images.isNotEmpty ? destination.images.first : '';
      location = destination.location;
      // price = 1000; // Default temple entry
      id = destination.id?.toString() ??
          destination.templeId?.toString() ??
          ''; // Extract ID
      print('Temple ID: $id'); // Debug log
    } else if (type == 'pilgrimage') {
      title = destination.title;
      subtitle = destination.description;
      imageUrl = destination.image;
      location = destination.destination;
      // price = destination.startingPrice.toDouble();
      days = destination.days;
      id = destination.id?.toString() ??
          destination.packageId?.toString() ??
          ''; // Extract ID
      print('Pilgrimage ID: $id'); // Debug log
    } else if (type == 'festival') {
      title = destination.name;
      subtitle = destination.description;
      imageUrl = destination.image;
      location = destination.location;
      // price = 0; // Free entry for festivals
      id = destination.id?.toString() ??
          destination.festivalId?.toString() ??
          ''; // Extract ID
      print('Festival ID: $id'); // Debug log
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          print('Tapped: $title, Type: $type, ID: $id'); // Debug log
          onTap();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with Badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Image.network(
                    imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        width: double.infinity,
                        color: Colors.grey[200],
                        child: Icon(
                          type == 'temple'
                              ? Icons.temple_buddhist
                              : type == 'pilgrimage'
                                  ? Icons.flight_takeoff
                                  : Icons.festival,
                          color: Colors.grey[400],
                          size: 50,
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '4.7',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (type == 'pilgrimage')
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${days} days',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          location,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Price and Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            type == 'pilgrimage'
                                ? 'Starting from'
                                : 'Entry from',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          // Text(
                          //   // price > 0
                          //       ? '₹${price.toStringAsFixed(0)}'
                          //       : 'Free Entry',
                          //   style: TextStyle(
                          //     fontSize: 20,
                          //     fontWeight: FontWeight.bold,
                          //     color: primaryColor,
                          //   ),
                          // ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          print(
                              'Explore button tapped: $title, Type: $type, ID: $id'); // Debug log
                          onTap();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        child: Text(
                            type == 'pilgrimage' ? 'View Package' : 'Explore'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpiritualCategoriesSection(
      Color primaryColor, BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Spiritual Categories',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Explore different paths to spiritual enlightenment',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
            children: [
              _buildSpiritualCategoryCard(
                'Temples',
                'https://i0.wp.com/weekendyaari.in/wp-content/uploads/2025/05/Jagannath-Temple-Puri-%E2%80%93-Complete-Guide-.jpg?fit=720%2C480&ssl=1',
                Icons.temple_buddhist_rounded,
                primaryColor,
                context,
              ),
              _buildSpiritualCategoryCard(
                'Pilgrimage',
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQFizofFWREPv5ycNcHmLjK6D4TUGL6k5Drg&s',
                Icons.flight_takeoff_rounded,
                primaryColor,
                context,
              ),
              _buildSpiritualCategoryCard(
                'Festivals',
                'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
                Icons.festival_rounded,
                primaryColor,
                context,
              ),
              _buildSpiritualCategoryCard(
                'Rituals',
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6gQ1vlqE4_yHe8g6sj1G688q4744fdBeB-Q&s',
                Icons.spa_rounded,
                primaryColor,
                context,
              ),
              // _buildSpiritualCategoryCard(
              //   'Meditation',
              //   'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
              //   Icons.self_improvement_rounded,
              //   primaryColor,
              //   context,
              // ),
              // _buildSpiritualCategoryCard(
              //   'Yoga',
              //   'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
              //   Icons.fitness_center_rounded,
              //   primaryColor,
              //   context,
              // ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpiritualCategoryCard(
    String title,
    String imageUrl,
    IconData icon,
    Color primaryColor,
    BuildContext context,
  ) {
    return InkWell(
      onTap: () => _showCategoryModal(context, title),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Image.network(
                imageUrl,
                height: double.infinity,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    icon,
                    color: primaryColor,
                    size: 18,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(Color primaryColor, BuildContext context) {
    return Container(
      height: 320,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Image Carousel
            PageView(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: _heroImages.map((image) {
                return _buildHeroImage(image['url']!);
              }).toList(),
            ),

            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.8),
                  ],
                  stops: const [0.3, 0.9],
                ),
              ),
            ),

            // Content
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Main Heading
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    child: Text(
                      _heroImages[_currentPage]['title']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Subtitle
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 700),
                    child: Text(
                      _heroImages[_currentPage]['subtitle']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // CTA Button
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 900),
                    child: ElevatedButton(
                      onPressed: () => _showExploreModal(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 16),
                        elevation: 12,
                        shadowColor: primaryColor.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, size: 20),
                          SizedBox(width: 10),
                          Text(
                            'Begin Your Journey',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Image Indicator Dots
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_heroImages.length, (index) {
                        return _buildIndicatorDot(index);
                      }),
                    ),
                  ),
                ],
              ),
            ),

            // Top Badge
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_rounded,
                      color: primaryColor,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Trusted Spiritual Platform',
                      style: TextStyle(
                        color: Color(0xFF1a1a1a),
                        fontSize: 10,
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

  Widget _buildHeroImage(String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildIndicatorDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _currentPage == index ? 20 : 8,
      height: 8,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: _currentPage == index
            ? Colors.white
            : Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildSpiritualOffersSection(
      Color primaryColor, BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Spiritual Offers & Benefits',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSpiritualOfferCard(
                  'Group Pilgrimage',
                  'Save 30%',
                  'For families & groups',
                  Icons.groups,
                  Colors.orange,
                  context,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSpiritualOfferCard(
                  'Advance Booking',
                  '25% Off',
                  'Book 2 months in advance',
                  Icons.calendar_month,
                  Colors.green,
                  context,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildSpiritualOfferCard(
                  'Senior Citizen',
                  '20% Off',
                  'Special discounts for seniors',
                  Icons.elderly,
                  Colors.purple,
                  context,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSpiritualOfferCard(
                  'First Visit',
                  '15% Off',
                  'On your first spiritual journey',
                  Icons.celebration,
                  Colors.blue,
                  context,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpiritualOfferCard(
    String title,
    String discount,
    String condition,
    IconData icon,
    Color color,
    BuildContext context,
  ) {
    return InkWell(
      onTap: () => _showOfferDetailsModal(context, title, discount, condition),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.8), color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              discount,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              condition,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallToActionSection(Color primaryColor, BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, Color.lerp(primaryColor, Colors.purple, 0.3)!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Need Spiritual Guidance?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Our spiritual advisors can help plan your perfect pilgrimage',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _showContactExpertModal(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.phone_in_talk),
                      SizedBox(width: 8),
                      Text(
                        'Talk to Expert',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.spa_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  // Navigation methods
  void _navigateToSpiritualDetails(
      BuildContext context, dynamic destination, String type) {
    if (type == 'temple') {
      final templeId = destination.id?.toString() ?? '0';
      print('Navigating to temple detail with ID: $templeId');
      context.pushNamed(
        'templeDetail', // Use the route name, not the path
        pathParameters: {'templeId': templeId},
      );
    } else if (type == 'pilgrimage') {
      final pilgrimageId = destination.id?.toString() ?? '0';
      print('Navigating to pilgrimage detail with ID: $pilgrimageId');
      context.pushNamed(
        'pilgrimageDetail', // Use the route name, not the path
        pathParameters: {'pilgrimageId': pilgrimageId},
      );
    } else if (type == 'festival') {
      final festivalId = destination.id?.toString() ?? '0';
      print('Navigating to festival detail with ID: $festivalId');
      context.pushNamed(
        'festivalDetail', // Use the route name, not the path
        pathParameters: {'festivalId': festivalId},
      );
    }
  }

  void _navigateToSpiritualListing(BuildContext context, String type) {
    if (type == 'temple') {
      context.go(AppRoutes.templeListing);
    } else if (type == 'pilgrimage') {
      // Create a route for pilgrimage listing or use existing one
      _showComingSoonModal(context, 'Pilgrimage Listing');
    } else if (type == 'festival') {
      // Create a route for festival listing or use existing one
      _showComingSoonModal(context, 'Festival Listing');
    }
  }

  void _showComingSoonModal(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: const Text('This feature is coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // Drawer
  Widget _buildDrawer(BuildContext context, Color primaryColor) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.70,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          right: Radius.circular(16),
        ),
      ),
      elevation: 16,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey[50]!,
              Colors.grey[100]!,
            ],
          ),
        ),
        child: Column(
          children: [
            // Header Section
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryColor,
                    Color.lerp(primaryColor, Colors.purple, 0.3)!
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text(
                          'ANAND Devocation',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '"Dharmo Rakshati Rakshitah"',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.circle,
                                color: Colors.white.withOpacity(0.8),
                                size: 8,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Spiritual Seeker',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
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

            // Navigation Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                children: [
                  _buildDrawerItem(
                    icon: Icons.home_filled,
                    title: 'Home',
                    onTap: () => _closeDrawer(context),
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.temple_buddhist_rounded,
                    title: 'Temples',
                    onTap: () {
                      _closeDrawer(context);
                      context.goNamed(AppRoutes.templeListing);
                    },
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.flight_takeoff_rounded,
                    title: 'Pilgrimage',
                    onTap: () {
                      _closeDrawer(context);
                      context.goNamed(AppRoutes.pilgrimageDetail);
                    },
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.festival_rounded,
                    title: 'Festivals',
                    onTap: () {
                      _closeDrawer(context);
                      context.goNamed(AppRoutes.festivalDetail);
                    },
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.book_online_rounded,
                    title: 'Book Darshan',
                    onTap: () {
                      _closeDrawer(context);
                      context.goNamed(AppRoutes.bookingScreen);
                    },
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.bookmark_border,
                    title: 'My Spiritual Trips',
                    onTap: () {
                      _closeDrawer(context);
                      context.goNamed(AppRoutes.myTrips);
                    },
                    primaryColor: primaryColor,
                  ),

                  // Divider with section title
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.grey,
                            thickness: 0.5,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'SPIRITUAL',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.grey,
                            thickness: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildDrawerItem(
                    icon: Icons.spa_rounded,
                    title: 'Meditation Guides',
                    onTap: () => _showMeditationModal(context),
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.self_improvement_rounded,
                    title: 'Yoga & Wellness',
                    onTap: () => _showYogaModal(context),
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.menu_book_rounded,
                    title: 'Spiritual Texts',
                    onTap: () => _showScripturesModal(context),
                    primaryColor: primaryColor,
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.grey,
                            thickness: 0.5,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'ACCOUNT',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.grey,
                            thickness: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildDrawerItem(
                    icon: Icons.person_outline,
                    title: 'Sign In',
                    isHighlighted: true,
                    onTap: () {
                      context.goNamed(AppRoutes.profileScreen);
                      // _closeDrawer(context);
                      // _showSignInModal(context);
                    },
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () => _closeDrawer(context),
                    primaryColor: primaryColor,
                  ),
                  _buildDrawerItem(
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    onTap: () => _closeDrawer(context),
                    primaryColor: primaryColor,
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '© 2024 Anand Devocation. All rights reserved.',
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required Color primaryColor,
    bool isHighlighted = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color:
            isHighlighted ? primaryColor.withOpacity(0.1) : Colors.transparent,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isHighlighted ? primaryColor : Colors.grey[700],
          size: 22,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.w500,
            color: isHighlighted ? primaryColor : Colors.grey[800],
            fontSize: 14,
          ),
        ),
        trailing: isHighlighted
            ? Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 12,
                ),
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        visualDensity: const VisualDensity(vertical: -2),
        onTap: onTap,
      ),
    );
  }

  void _closeDrawer(BuildContext context) {
    Navigator.pop(context);
  }

  // Modal Functions
  void _showExploreModal(BuildContext context) {
    _showSpiritualModal(context, 'Explore Spiritual Journeys',
        'Discover sacred destinations and divine experiences');
  }

  void _showSignInModal(BuildContext context) {
    _showSpiritualModal(context, 'Sign In',
        'Access your spiritual journey account and personal blessings');
  }

  void _showOfferModal(BuildContext context) {
    _showSpiritualModal(context, 'Special Offers',
        'Explore spiritual discounts and pilgrimage packages');
  }

  void _showAllSpiritualModal(BuildContext context, String title) {
    _showSpiritualModal(
        context, title, 'Browse all spiritual destinations and experiences');
  }

  void _showCategoryModal(BuildContext context, String title) {
    _showSpiritualModal(context, title, 'Explore this spiritual category');
  }

  void _showOfferDetailsModal(
      BuildContext context, String title, String discount, String condition) {
    _showSpiritualModal(context, title, '$discount - $condition');
  }

  void _showContactExpertModal(BuildContext context) {
    _showSpiritualModal(context, 'Spiritual Guidance',
        'Connect with our spiritual advisors for personalized guidance');
  }

  void _showRitualsModal(BuildContext context) {
    _showSpiritualModal(context, 'Spiritual Rituals',
        'Learn about sacred rituals and ceremonies');
  }

  void _showMeditationModal(BuildContext context) {
    _showSpiritualModal(context, 'Meditation Guides',
        'Learn meditation techniques for inner peace');
  }

  void _showYogaModal(BuildContext context) {
    _showSpiritualModal(context, 'Yoga & Wellness',
        'Explore yoga practices for spiritual growth');
  }

  void _showScripturesModal(BuildContext context) {
    _showSpiritualModal(
        context, 'Spiritual Texts', 'Access sacred scriptures and teachings');
  }

  void _showSpiritualModal(
      BuildContext context, String title, String subtitle) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.temple_buddhist_rounded,
                color: Theme.of(context).primaryColor,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Explore'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getGreeting(int hour) {
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }
}
