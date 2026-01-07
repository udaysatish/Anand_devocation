import 'package:anand_dev/models/travel_options_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:anand_dev/providers/temple_provider.dart';
import 'package:anand_dev/providers/booking_provider.dart';
import 'package:anand_dev/models/temple_model.dart';
import 'package:go_router/go_router.dart';

class TempleDetailScreen extends StatefulWidget {
  final String templeId;

  const TempleDetailScreen({super.key, required this.templeId});

  @override
  State<TempleDetailScreen> createState() => _TempleDetailScreenState();
}

class _TempleDetailScreenState extends State<TempleDetailScreen> {
  int _currentImageIndex = 0;
  bool _isDescriptionExpanded = false;
  String? _selectedDarshanOptionId;
  DateTime? _selectedDate;
  bool _includeHotelStay = false;
  int _tripDays = 1;
  String? _selectedHotelOptionId;
  List<HotelOption> _hotelOptions = [];

  // Sample hotel options (in real app, fetch from API/provider)
  final List<HotelOption> _defaultHotelOptions = [
    HotelOption(
      id: 'hotel1',
      name: 'Premium Hotel',
      pricePerNight: 2500,
      rating: 4.5,
      amenities: ['Free WiFi', 'Breakfast', 'Swimming Pool', 'AC'],
      distanceFromTemple: '1.2 km',
    ),
    HotelOption(
      id: 'hotel2',
      name: 'Standard Hotel',
      pricePerNight: 1500,
      rating: 4.0,
      amenities: ['Free WiFi', 'Breakfast', 'AC'],
      distanceFromTemple: '2.5 km',
    ),
    HotelOption(
      id: 'hotel3',
      name: 'Budget Hotel',
      pricePerNight: 800,
      rating: 3.5,
      amenities: ['Free WiFi', 'AC'],
      distanceFromTemple: '3.0 km',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _hotelOptions = _defaultHotelOptions;
  }

  void _shareTemple(BuildContext context, Temple temple) async {
    try {
      final String shareText = _buildShareText(temple);

      await Share.share(
        shareText,
        subject: 'Visit ${temple.name} - Sacred Temple Experience',
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${temple.name} shared successfully!'),
            backgroundColor: const Color(0xFF8B5CF6),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to share: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  String _buildShareText(Temple temple) {
    final StringBuffer shareText = StringBuffer();

    shareText.writeln('🛕 Sacred Temple: ${temple.name} 🛕');
    shareText.writeln();
    shareText.writeln('📍 Location: ${temple.location}');
    shareText.writeln('⭐ Rating: ${temple.rating}/5');
    shareText.writeln();

    if (temple.facilities.isNotEmpty) {
      shareText.writeln('🎯 Highlights:');
      for (final facility in temple.facilities.take(3)) {
        shareText.writeln('   • $facility');
      }
      shareText.writeln();
    }

    if (temple.darshanOptions.isNotEmpty) {
      shareText.writeln('📿 Darshan Options:');
      for (final option in temple.darshanOptions) {
        shareText.writeln('   • ${option.type}: ₹${option.price}');
      }
      shareText.writeln();
    }

    shareText.writeln('Plan your spiritual journey with ANAND Devocation!');
    shareText.writeln();
    shareText.writeln('Book your darshan and experience divine blessings!');

    return shareText.toString();
  }

  void _proceedToBooking(BuildContext context, Temple temple) {
    if (_selectedDarshanOptionId != null && _selectedDate != null) {
      final darshanOption = temple.darshanOptions.firstWhere(
        (option) => option.id == _selectedDarshanOptionId!,
      );

      HotelOption? selectedHotel;
      if (_includeHotelStay && _selectedHotelOptionId != null) {
        selectedHotel = _hotelOptions.firstWhere(
          (hotel) => hotel.id == _selectedHotelOptionId!,
        );
      }

      // Navigate to booking confirmation
      context.pushNamed('bookingConfirmation', extra: {
        'templeId': temple.id,
        'templeName': temple.name,
        'darshanOption': darshanOption,
        'selectedDate': _selectedDate,
        'includeHotelStay': _includeHotelStay,
        'tripDays': _tripDays,
        'hotelOption': selectedHotel,
      });
    }
  }

  void _completeBooking(BuildContext context, Temple temple) {
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);

    final darshanPrice = temple.darshanOptions
        .firstWhere((option) => option.id == _selectedDarshanOptionId!)
        .price;

    double hotelTotal = 0;
    if (_includeHotelStay && _selectedHotelOptionId != null) {
      final hotelOption = _hotelOptions.firstWhere(
        (hotel) => hotel.id == _selectedHotelOptionId!,
      );
      hotelTotal = hotelOption.pricePerNight * _tripDays;
    }

    final totalAmount = darshanPrice + hotelTotal;

    bookingProvider.addBooking(
      templeId: temple.id,
      darshanOptionId: _selectedDarshanOptionId!,
      date: _selectedDate!,
      numberOfPersons: 1,
      templeName: temple.name,
      darshanType: temple.darshanOptions
          .firstWhere((option) => option.id == _selectedDarshanOptionId!)
          .type,
      amount: totalAmount,
     
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Booking Successful!'),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // Calculate total price
  double _calculateTotal(Temple temple) {
    double total = 0;

    // Add darshan price
    if (_selectedDarshanOptionId != null) {
      final darshanOption = temple.darshanOptions.firstWhere(
        (option) => option.id == _selectedDarshanOptionId!,
      );
      total += darshanOption.price;
    }

    // Add hotel price if included
    if (_includeHotelStay && _selectedHotelOptionId != null) {
      final hotelOption = _hotelOptions.firstWhere(
        (hotel) => hotel.id == _selectedHotelOptionId!,
      );
      total += hotelOption.pricePerNight * _tripDays;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final backgroundColor = theme.colorScheme.background;
    final templeProvider = Provider.of<TempleProvider>(context);
    final temple = templeProvider.getTempleById(widget.templeId);

    final totalPrice = _calculateTotal(temple);
    final darshanPrice = _selectedDarshanOptionId != null
        ? temple.darshanOptions
            .firstWhere((option) => option.id == _selectedDarshanOptionId!)
            .price
        : 0;
    final hotelPrice = _includeHotelStay && _selectedHotelOptionId != null
        ? _hotelOptions
                .firstWhere((hotel) => hotel.id == _selectedHotelOptionId!)
                .pricePerNight *
            _tripDays
        : 0;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            stretch: true,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  temple.images.isNotEmpty
                      ? PageView.builder(
                          itemCount: temple.images.length,
                          onPageChanged: (index) {
                            setState(() => _currentImageIndex = index);
                          },
                          itemBuilder: (context, index) => Image.network(
                            temple.images[index],
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                color: Colors.grey.shade100,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                    strokeWidth: 2,
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey.shade100,
                                child: Center(
                                  child: Icon(
                                    Icons.temple_buddhist_rounded,
                                    size: 100,
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      : Container(
                          color: Colors.grey.shade100,
                          child: Center(
                            child: Icon(
                              Icons.temple_buddhist_rounded,
                              size: 100,
                              color: Colors.grey.shade300,
                            ),
                          ),
                        ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.4),
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black.withOpacity(0.1),
                        ],
                        stops: const [0.0, 0.2, 0.8, 1.0],
                      ),
                    ),
                  ),
                  if (temple.images.length > 1)
                    Positioned(
                      bottom: 30,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          temple.images.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: _currentImageIndex == index ? 32 : 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: _currentImageIndex == index
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            pinned: true,
            backgroundColor: Colors.transparent,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF8B5CF6)),
                onPressed: () => context.pop(),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.share, color: Color(0xFF8B5CF6)),
                  onPressed: () => _shareTemple(context, temple),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              temple.name,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  temple.location,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.amber.withOpacity(0.3),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.amber, size: 18),
                                const SizedBox(width: 4),
                                Text(
                                  temple.rating.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '${temple.reviewCount} reviews',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  _buildQuickFacts(temple),
                  const SizedBox(height: 32),
                  _buildDarshanOptions(temple, primaryColor),
                  const SizedBox(height: 32),
                  if (_selectedDarshanOptionId != null)
                    _buildDateSelection(context),
                  const SizedBox(height: 32),
                  if (_selectedDate != null && _selectedDarshanOptionId != null)
                    _buildTripPlanningSection(context, temple),
                  const SizedBox(height: 32),
                  if (_includeHotelStay && _selectedDate != null)
                    _buildHotelOptionsSection(context, primaryColor),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'About the Temple',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          temple.description,
                          maxLines: _isDescriptionExpanded ? null : 4,
                          overflow: _isDescriptionExpanded
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade700,
                            height: 1.6,
                          ),
                        ),
                        if (temple.description.length > 200)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                setState(() => _isDescriptionExpanded =
                                    !_isDescriptionExpanded);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _isDescriptionExpanded
                                        ? 'Read Less'
                                        : 'Read More',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF8B5CF6),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    _isDescriptionExpanded
                                        ? Icons.expand_less_rounded
                                        : Icons.expand_more_rounded,
                                    size: 20,
                                    color: const Color(0xFF8B5CF6),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Temple Information',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoSection(
                    'Facilities',
                    temple.facilities,
                    Icons.verified_rounded,
                    const Color(0xFF10B981),
                  ),
                  const SizedBox(height: 24),
                  _buildInfoSection(
                    'Major Festivals',
                    temple.festivals,
                    Icons.festival_rounded,
                    const Color(0xFFF59E0B),
                  ),
                  const SizedBox(height: 24),
                  _buildInfoSection(
                    'Best Time to Visit',
                    [temple.bestTimeToVisit],
                    Icons.calendar_month_rounded,
                    const Color(0xFF8B5CF6),
                  ),
                  const SizedBox(height: 24),
                  _buildInfoSection(
                    'Historical Significance',
                    [temple.history],
                    Icons.history_edu_rounded,
                    const Color(0xFF6366F1),
                  ),
                  const SizedBox(height: 40),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFF59E0B).withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.security_rounded,
                          color: const Color(0xFFF59E0B),
                          size: 28,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Safety Guidelines',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF92400E),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Maintain social distancing, wear masks, and follow temple guidelines for a safe spiritual experience.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color:
                                      const Color(0xFF92400E).withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Price Breakdown
            if (_selectedDarshanOptionId != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (darshanPrice > 0)
                      _buildPriceRow('Darshan', '₹${darshanPrice.toInt()}'),
                    if (_includeHotelStay && hotelPrice > 0)
                      _buildPriceRow(
                        'Hotel (${_tripDays} ${_tripDays == 1 ? 'night' : 'nights'})',
                        '₹${hotelPrice.toInt()}',
                      ),
                    if (_selectedDarshanOptionId != null &&
                        (darshanPrice > 0 || hotelPrice > 0))
                      Divider(
                        color: Colors.grey.shade300,
                        height: 20,
                      ),
                    if (_selectedDarshanOptionId != null)
                      _buildPriceRow(
                        'Total',
                        '₹${totalPrice.toInt()}',
                        isTotal: true,
                      ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedDarshanOptionId != null
                            ? 'Selected Option'
                            : 'Starting from',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _selectedDarshanOptionId != null
                            ? '₹${totalPrice.toInt()}'
                            : '₹${temple.darshanOptions.isNotEmpty ? temple.darshanOptions.map((e) => e.price).reduce((a, b) => a < b ? a : b).toInt() : 0}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8B5CF6),
                        ),
                      ),
                      if (_selectedDate != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            DateFormat('dd MMM yyyy').format(_selectedDate!),
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ),
                      if (_includeHotelStay)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            '${_tripDays} ${_tripDays == 1 ? 'night' : 'nights'}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    onPressed: _selectedDarshanOptionId != null &&
                            _selectedDate != null &&
                            (!_includeHotelStay ||
                                (_includeHotelStay &&
                                    _selectedHotelOptionId != null))
                        ? () {
                            final darshanOption = temple.darshanOptions
                                .firstWhere((opt) =>
                                    opt.id == _selectedDarshanOptionId!);

                            HotelOption? selectedHotel;
                            if (_includeHotelStay &&
                                _selectedHotelOptionId != null) {
                              selectedHotel = _hotelOptions.firstWhere(
                                (hotel) => hotel.id == _selectedHotelOptionId!,
                              );
                            }

                            context.pushNamed('bookNow', extra: {
                              'templeId': temple.id,
                              'darshanOptionId': _selectedDarshanOptionId!,
                              'selectedDate': _selectedDate!,
                              'includeHotelStay': _includeHotelStay,
                              'tripDays': _tripDays,
                              'hotelOption': selectedHotel,
                              
                            });
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B5CF6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                      shadowColor: const Color(0xFF8B5CF6).withOpacity(0.3),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.book_online_rounded, size: 18),
                        SizedBox(width: 6),
                        Text(
                          'Book Now',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickFacts(Temple temple) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFf8f9fa),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFactItem(Icons.access_time, '2-4 Hours', 'Darshan Time'),
          _buildFactItem(
              Icons.calendar_today, temple.bestTimeToVisit, 'Best Time'),
          _buildFactItem(Icons.people, 'All Ages', 'Suitable For'),
          _buildFactItem(Icons.emoji_emotions, 'Divine', 'Experience'),
        ],
      ),
    );
  }

  Widget _buildFactItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: const Color(0xFF8B5CF6), size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildDarshanOptions(Temple temple, Color primaryColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Darshan Options',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        ...temple.darshanOptions.map((option) {
          final isSelected = _selectedDarshanOptionId == option.id;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color:
                      isSelected ? primaryColor : Colors.grey.withOpacity(0.2),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    _selectedDarshanOptionId = option.id;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.confirmation_number_rounded,
                              color: primaryColor,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  option.type,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                Text(
                                  option.description,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                option.price == 0
                                    ? 'FREE'
                                    : '₹${option.price.toInt()}',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                              Text(
                                option.duration,
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: option.inclusions
                            .map((inclusion) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    inclusion,
                                    style: const TextStyle(
                                      color: Color(0xFF10B981),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildDateSelection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Date',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose your preferred date for darshan',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () async {
              final selectedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 60)),
                builder: (context, child) => Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: Theme.of(context).colorScheme.primary,
                      onPrimary: Colors.white,
                      surface: Colors.white,
                      onSurface: Colors.black,
                    ),
                    dialogBackgroundColor: Colors.white,
                  ),
                  child: child!,
                ),
              );
              if (selectedDate != null) {
                setState(() {
                  _selectedDate = selectedDate;
                });
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    color: Theme.of(context).colorScheme.primary,
                    size: 24,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      _selectedDate == null
                          ? 'Choose a date for darshan'
                          : DateFormat('EEEE, MMMM d, yyyy')
                              .format(_selectedDate!),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: _selectedDate == null
                            ? Colors.grey.shade500
                            : Colors.black,
                      ),
                    ),
                  ),
                  if (_selectedDate != null)
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _selectedDate = null;
                        });
                      },
                      icon: Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: Colors.grey.shade500,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTripPlanningSection(BuildContext context, Temple temple) {
    final checkOutDate = _selectedDate!.add(Duration(days: _tripDays));

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trip Planning',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Customize your spiritual journey',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),

          // Hotel Stay Toggle
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SwitchListTile(
              title: const Text(
                'Include Hotel Stay',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
              subtitle: Text(
                'Stay comfortably near the temple',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
              secondary: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF8B5CF6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.hotel_rounded,
                  color: Color(0xFF8B5CF6),
                  size: 24,
                ),
              ),
              value: _includeHotelStay,
              onChanged: (value) {
                setState(() {
                  _includeHotelStay = value;
                  if (!value) {
                    _selectedHotelOptionId = null;
                  }
                });
              },
              activeColor: const Color(0xFF8B5CF6),
            ),
          ),

          // Trip Duration
          if (_includeHotelStay) ...[
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trip Duration',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'How many nights would you like to stay?',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$_tripDays ${_tripDays == 1 ? 'night' : 'nights'}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: _tripDays > 1
                              ? () {
                                  setState(() {
                                    _tripDays--;
                                  });
                                }
                              : null,
                          icon: Container(
                            decoration: BoxDecoration(
                              color: _tripDays > 1
                                  ? const Color(0xFF8B5CF6).withOpacity(0.1)
                                  : Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.remove,
                              size: 20,
                              color: _tripDays > 1
                                  ? const Color(0xFF8B5CF6)
                                  : Colors.grey,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Text(
                            '$_tripDays',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: _tripDays < 7
                              ? () {
                                  setState(() {
                                    _tripDays++;
                                  });
                                }
                              : null,
                          icon: Container(
                            decoration: BoxDecoration(
                              color: _tripDays < 7
                                  ? const Color(0xFF8B5CF6).withOpacity(0.1)
                                  : Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.add,
                              size: 20,
                              color: _tripDays < 7
                                  ? const Color(0xFF8B5CF6)
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F9FF),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: const Color(0xFF0EA5E9).withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_month_rounded,
                        color: const Color(0xFF0EA5E9),
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Trip Dates',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                            Text(
                              '${DateFormat('MMM dd').format(_selectedDate!)} - ${DateFormat('MMM dd, yyyy').format(checkOutDate)}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF1F2937),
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
          ],
        ],
      ),
    );
  }

  Widget _buildHotelOptionsSection(BuildContext context, Color primaryColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Hotel',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Choose from our curated hotels near the temple',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 16),
        ..._hotelOptions.map((hotel) {
          final isSelected = _selectedHotelOptionId == hotel.id;
          final totalPrice = hotel.pricePerNight * _tripDays;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color:
                      isSelected ? primaryColor : Colors.grey.withOpacity(0.2),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    _selectedHotelOptionId = hotel.id;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.hotel_rounded,
                              color: Color(0xFF8B5CF6),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hotel.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber.shade600,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      hotel.rating.toString(),
                                      style: TextStyle(
                                        color: Colors.grey[700],
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Icon(
                                      Icons.location_on,
                                      color: Colors.grey[600],
                                      size: 14,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      hotel.distanceFromTemple,
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '₹${hotel.pricePerNight}/night',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                              Text(
                                '₹${totalPrice.toInt()} total',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Amenities
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: hotel.amenities
                            .map((amenity) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    amenity,
                                    style: const TextStyle(
                                      color: Color(0xFF10B981),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildPriceRow(String label, String amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: isTotal ? 14 : 12,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: isTotal ? const Color(0xFF8B5CF6) : Colors.grey[800],
              fontSize: isTotal ? 16 : 12,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(
    String title,
    List<String> items,
    IconData icon,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 24, color: color),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...items
            .map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.circle_rounded, size: 8, color: color),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ],
    );
  }
}

// Hotel Option Model
class HotelOption {
  final String id;
  final String name;
  final double pricePerNight;
  final double rating;
  final List<String> amenities;
  final String distanceFromTemple;

  HotelOption({
    required this.id,
    required this.name,
    required this.pricePerNight,
    required this.rating,
    required this.amenities,
    required this.distanceFromTemple,
  });
}
