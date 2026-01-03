// providers/pilgrimage_provider.dart
import 'package:flutter/foundation.dart';

// Models
class PilgrimagePackage {
  final String id;
  final String title;
  final String description;
  final String image;
  final int days;
  final int startingPrice;
  final List<String> inclusions;
  final List<String> highlights;
  final String category;
  final double rating;
  final int reviews;
  final String? destination;
  final int maxPersons; // Added for booking functionality

  PilgrimagePackage({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.days,
    required this.startingPrice,
    required this.inclusions,
    required this.highlights,
    required this.category,
    this.rating = 4.5,
    this.reviews = 0,
    this.destination,
    this.maxPersons = 10, // Default max persons
  });
}

class PilgrimageBooking {
  final String id;
  final String packageId;
  final String packageName;
  final double basePrice;
  final int numberOfPersons;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> selectedAddons;
  final DateTime createdAt;
  final String status;
  final String bookingReference;

  PilgrimageBooking({
    required this.id,
    required this.packageId,
    required this.packageName,
    required this.basePrice,
    required this.numberOfPersons,
    required this.startDate,
    required this.endDate,
    required this.selectedAddons,
    required this.createdAt,
    required this.status,
    required this.bookingReference,
  });

  double get totalPrice {
    return basePrice * numberOfPersons;
  }

  PilgrimageBooking copyWith({
    String? id,
    String? packageId,
    String? packageName,
    double? basePrice,
    int? numberOfPersons,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? selectedAddons,
    DateTime? createdAt,
    String? status,
    String? bookingReference,
  }) {
    return PilgrimageBooking(
      id: id ?? this.id,
      packageId: packageId ?? this.packageId,
      packageName: packageName ?? this.packageName,
      basePrice: basePrice ?? this.basePrice,
      numberOfPersons: numberOfPersons ?? this.numberOfPersons,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      selectedAddons: selectedAddons ?? this.selectedAddons,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      bookingReference: bookingReference ?? this.bookingReference,
    );
  }
}

// Main Provider
class PilgrimageProvider extends ChangeNotifier {
  final List<PilgrimagePackage> _packages = [
    PilgrimagePackage(
      id: '1',
      title: 'Char Dham Yatra',
      description:
          'Embark on a sacred journey to the four abodes of God in the Himalayas. Visit Yamunotri, Gangotri, Kedarnath, and Badrinath for a complete spiritual experience.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJsWxLJqjyLI9tedl1xTLUfyVhlI27KXCtpg&s',
      days: 12,
      startingPrice: 45000,
      inclusions: [
        'Accommodation in 3-star hotels',
        'All meals (breakfast, lunch, dinner)',
        'AC transportation throughout',
        'Tour guide services',
        'Entry fees to all temples',
        'Medical support team',
      ],
      highlights: [
        'Visit all four Dhams',
        'Holy dip in Gangotri',
        'Kedarnath temple darshan',
        'Badrinath temple visit',
        'Scenic Himalayan views',
      ],
      category: 'Himalayan Pilgrimage',
      rating: 4.8,
      reviews: 245,
      destination: "Uttarakhand",
      maxPersons: 15,
    ),
    PilgrimagePackage(
      id: '2',
      title: 'South Temple Tour',
      description:
          'Explore the architectural marvels and spiritual centers of South India. Visit ancient temples in Tamil Nadu, Karnataka, and Andhra Pradesh.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8dqgSWwjbyueVH1OObOTldK0h9_GR4XqsNw&s',
      days: 8,
      startingPrice: 32000,
      inclusions: [
        'Accommodation in heritage hotels',
        'South Indian meals',
        'AC coach transportation',
        'English speaking guide',
        'Temple entry fees',
        'Cultural performances',
      ],
      highlights: [
        'Meenakshi Temple, Madurai',
        'Brihadeeswarar Temple, Thanjavur',
        'Tirupati Balaji Temple',
        'Murudeshwar Temple',
        'Rameswaram Temple',
      ],
      category: 'South India Tour',
      rating: 4.6,
      reviews: 189,
      destination: "South India",
      maxPersons: 12,
    ),
    PilgrimagePackage(
      id: '3',
      title: 'Maharashtra Pilgrimage',
      description:
          'Discover the spiritual heritage of Maharashtra with visits to ancient temples, caves, and pilgrimage sites across the state.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfiJ6Tbw9jF9Cf6102C4Q0D_9r48bZL7wBKQ&s',
      days: 6,
      startingPrice: 25000,
      inclusions: [
        'Hotel accommodation',
        'Maharashtrian cuisine meals',
        'Transportation',
        'Local guide',
        'Entry tickets',
        'Travel insurance',
      ],
      highlights: [
        'Shirdi Sai Baba Temple',
        'Trimbakeshwar Shiva Temple',
        'Ellora and Ajanta Caves',
        'Pandharpur Vithoba Temple',
        'Ashtavinayak Temples',
      ],
      category: 'Maharashtra Tour',
      rating: 4.4,
      reviews: 156,
      destination: "Maharashtra",
      maxPersons: 8,
    ),
    PilgrimagePackage(
      id: '4',
      title: 'Golden Temple Tour',
      description:
          'Experience the divine serenity of Sikhism\'s holiest shrine, the Golden Temple in Amritsar, along with other important Sikh pilgrimage sites.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSB3JfJEoZz14A2S8qaMFDMDyN8tTZO4IX2dw&s',
      days: 5,
      startingPrice: 18000,
      inclusions: [
        'Hotel stay near Golden Temple',
        'Langar (community kitchen) meals',
        'Local transportation',
        'Sikh heritage guide',
        'All temple visits',
        'Wagah Border ceremony',
      ],
      highlights: [
        'Golden Temple, Amritsar',
        'Jallianwala Bagh',
        'Anandpur Sahib',
        'Hemkund Sahib',
        'Partition Museum',
      ],
      category: 'Sikh Pilgrimage',
      rating: 4.7,
      reviews: 278,
      destination: "Punjab",
      maxPersons: 10,
    ),
  ];

  PilgrimageBooking? _currentBooking;
  
  List<PilgrimagePackage> get packages => _packages;
  PilgrimageBooking? get currentBooking => _currentBooking;

  // Package Management Methods
  PilgrimagePackage getPackageById(String id) {
    return _packages.firstWhere((package) => package.id == id);
  }

  List<PilgrimagePackage> getPackagesByCategory(String category) {
    return _packages.where((package) => package.category == category).toList();
  }

  List<PilgrimagePackage> getFeaturedPackages() {
    return _packages.where((package) => package.rating >= 4.5).toList();
  }

  // Booking Management Methods
  void createNewBooking({
    required String packageId,
    required String packageName,
    required double basePrice,
    required int numberOfPersons,
    required DateTime startDate,
    required DateTime endDate,
    required List<String> selectedAddons,
  }) {
    _currentBooking = PilgrimageBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      packageId: packageId,
      packageName: packageName,
      basePrice: basePrice,
      numberOfPersons: numberOfPersons,
      startDate: startDate,
      endDate: endDate,
      selectedAddons: selectedAddons,
      createdAt: DateTime.now(),
      status: 'pending',
      bookingReference: 'PILG-${DateTime.now().millisecondsSinceEpoch}',
    );
    notifyListeners();
  }
  
  void updateNumberOfPersons(int persons) {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(numberOfPersons: persons);
      notifyListeners();
    }
  }
  
  void updateDates(DateTime startDate, DateTime endDate) {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(
        startDate: startDate,
        endDate: endDate,
      );
      notifyListeners();
    }
  }
  
  void toggleAddon(String addon) {
    if (_currentBooking != null) {
      final List<String> newAddons = List.from(_currentBooking!.selectedAddons);
      if (newAddons.contains(addon)) {
        newAddons.remove(addon);
      } else {
        newAddons.add(addon);
      }
      _currentBooking = _currentBooking!.copyWith(selectedAddons: newAddons);
      notifyListeners();
    }
  }
  
  void confirmBooking() {
    if (_currentBooking != null) {
      // In a real app, you would save to database here
      // For now, we'll just update the status
      _currentBooking = _currentBooking!.copyWith(status: 'confirmed');
      notifyListeners();
    }
  }
  
  void clearCurrentBooking() {
    _currentBooking = null;
    notifyListeners();
  }

  // Add new package (for admin functionality)
  void addPackage(PilgrimagePackage package) {
    _packages.add(package);
    notifyListeners();
  }

  // Remove package (for admin functionality)
  void removePackage(String packageId) {
    _packages.removeWhere((package) => package.id == packageId);
    notifyListeners();
  }

  // Search packages
  List<PilgrimagePackage> searchPackages(String query) {
    if (query.isEmpty) return _packages;
    return _packages.where((package) {
      return package.title.toLowerCase().contains(query.toLowerCase()) ||
          package.description.toLowerCase().contains(query.toLowerCase()) ||
          package.category.toLowerCase().contains(query.toLowerCase()) ||
          (package.destination?.toLowerCase().contains(query.toLowerCase()) ?? false);
    }).toList();
  }

  // Get packages by price range
  List<PilgrimagePackage> getPackagesByPriceRange(double min, double max) {
    return _packages.where((package) {
      return package.startingPrice >= min && package.startingPrice <= max;
    }).toList();
  }

  // Get packages by duration
  List<PilgrimagePackage> getPackagesByDuration(int minDays, int maxDays) {
    return _packages.where((package) {
      return package.days >= minDays && package.days <= maxDays;
    }).toList();
  }
}