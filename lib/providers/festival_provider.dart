// providers/festival_provider.dart
import 'package:flutter/foundation.dart';

// Models
class Festival {
  final String id;
  final String name;
  final String description;
  final String image;
  final String date;
  final String location;
  final List<String> rituals;
  final String significance;
  final double popularity;
  final bool isFeatured;
  final List<String> celebrationTips;
  final List<String> templeEvents;

  Festival({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.date,
    required this.location,
    required this.rituals,
    required this.significance,
    this.popularity = 0.0,
    this.isFeatured = false,
    this.celebrationTips = const [],
    this.templeEvents = const [],
  });
}

class FestivalBooking {
  final String id;
  final String festivalId;
  final String festivalName;
  final DateTime selectedDate;
  final int numberOfPersons;
  final List<String> selectedServices;
  final DateTime createdAt;
  final String status;
  final String bookingReference;

  FestivalBooking({
    required this.id,
    required this.festivalId,
    required this.festivalName,
    required this.selectedDate,
    required this.numberOfPersons,
    required this.selectedServices,
    required this.createdAt,
    required this.status,
    required this.bookingReference,
  });

  FestivalBooking copyWith({
    String? id,
    String? festivalId,
    String? festivalName,
    DateTime? selectedDate,
    int? numberOfPersons,
    List<String>? selectedServices,
    DateTime? createdAt,
    String? status,
    String? bookingReference,
  }) {
    return FestivalBooking(
      id: id ?? this.id,
      festivalId: festivalId ?? this.festivalId,
      festivalName: festivalName ?? this.festivalName,
      selectedDate: selectedDate ?? this.selectedDate,
      numberOfPersons: numberOfPersons ?? this.numberOfPersons,
      selectedServices: selectedServices ?? this.selectedServices,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      bookingReference: bookingReference ?? this.bookingReference,
    );
  }
}

// Main Provider
class FestivalProvider with ChangeNotifier {
  final List<Festival> _festivals = [
    Festival(
      id: '1',
      name: 'Maha Shivaratri',
      description:
          'The Great Night of Shiva, dedicated to Lord Shiva. Devotees observe fasting and offer special prayers throughout the night. Experience the divine energy as millions chant "Om Namah Shivaya" in unison.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM5_IL2HpL68XvRIbM9K3RbgDyfo5CKxWVkQ&s',
      date: 'March 8, 2026',
      location: 'Nationwide, especially at Shiva temples',
      rituals: [
        'Fasting (Vrat) from sunrise to next sunrise',
        'Night-long vigil (Jagaran) with chanting',
        'Shiva Linga Abhishekam with milk, honey, ghee',
        'Chanting of Om Namah Shivaya 108 times',
        'Offering of Bilva leaves to Lord Shiva',
        'Meditation and spiritual discourses',
      ],
      significance:
          'Maha Shivaratri marks the day when Lord Shiva performed the Tandava Nritya (cosmic dance). It is believed that sincere worship of Lord Shiva on this day grants moksha (liberation). The planetary positions on this night are said to be especially conducive for spiritual growth.',
      popularity: 9.5,
      isFeatured: true,
      celebrationTips: [
        'Wake up early and take a purifying bath',
        'Wear traditional white or saffron clothes',
        'Visit Shiva temple for special darshan',
        'Chant Shiva mantras throughout the night',
        'Practice meditation during the night',
        'Break fast next morning after prayers',
      ],
      templeEvents: [
        'Special Abhishekam at 12 AM',
        'Rudrabhishekam every 3 hours',
        'Bhajan Sandhya from 6 PM',
        'Cultural programs and discourses',
        'Free prasad distribution',
        'All-night temple opening',
      ],
    ),
    Festival(
      id: '2',
      name: 'Holi',
      description:
          'The vibrant festival of colors celebrates the victory of good over evil and the joyous arrival of spring. Experience the riot of colors, music, and traditional delicacies that mark this celebration of life and love.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXFHK90B8cC_wTwWs8_K100XhUKKLxys3zLQ&s',
      date: 'March 25, 2026',
      location: 'Throughout India',
      rituals: [
        'Holika Dahan (bonfire) on the eve',
        'Playing with organic colors (gulal)',
        'Singing traditional Holi songs',
        'Dancing to folk and modern music',
        'Special sweets preparation (gujiya, thandai)',
        'Visiting friends and family with colors',
      ],
      significance:
          'Holi celebrates the victory of Lord Vishnu\'s devotee Prahlada over his demoness aunt Holika. It also marks the eternal love of Radha and Krishna. The festival symbolizes the triumph of good over evil and the arrival of spring after winter.',
      popularity: 9.8,
      isFeatured: true,
      celebrationTips: [
        'Use organic, skin-friendly colors',
        'Apply oil on skin and hair before playing',
        'Wear old, comfortable clothes',
        'Stay hydrated with traditional drinks',
        'Respect others\' boundaries',
        'Clean up properly after celebrations',
      ],
      templeEvents: [
        'Special Holi aarti in temples',
        'Color play in temple premises',
        'Cultural dance performances',
        'Traditional music concerts',
        'Special bhandara (community feast)',
        'Krishna Leela performances',
      ],
    ),
    Festival(
      id: '3',
      name: 'Ram Navami',
      description:
          'Celebrates the divine birth of Lord Rama, the seventh avatar of Lord Vishnu and the heroic protagonist of the epic Ramayana. Experience the grandeur of processions, devotional singing, and spiritual discourses.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRT8NuJ2QmLkkDU8DRe7pHinLBeK7A1HjAb_A&s',
      date: 'April 17, 2026',
      location: 'Ayodhya, Uttar Pradesh and nationwide',
      rituals: [
        'Early morning temple prayers',
        'Bhajan and kirtan sessions',
        'Continuous Ramayana recitation',
        'Grand processions (Shobha Yatra)',
        'Fasting and charity activities',
        'Cultural dramas of Ramayana',
      ],
      significance:
          'Ram Navami celebrates the birth of Lord Rama, embodiment of righteousness, morality, and ideal kingship. His life teaches the principles of dharma, devotion, and duty. This day inspires followers to lead a life of virtue and righteousness.',
      popularity: 8.9,
      isFeatured: true,
      celebrationTips: [
        'Observe fast and read Ramayana',
        'Visit Rama temples for special darshan',
        'Participate in processions',
        'Chant Rama mantra 108 times',
        'Perform charity and help others',
        'Attend spiritual discourses',
      ],
      templeEvents: [
        'Special birth time celebrations',
        'Ramayana path and katha',
        'Procession with Rama idol',
        'Cultural programs and dramas',
        'Annadanam (free food distribution)',
        'All-day bhajan sessions',
      ],
    ),
    Festival(
      id: '4',
      name: 'Janmashtami',
      description:
          'Celebrates the celestial birth of Lord Krishna, the eighth avatar of Lord Vishnu, known for his divine plays and eternal teachings in the Bhagavad Gita. Experience the midnight celebrations and cultural festivities.',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGmeWX1323J6RnBYjOKuaKw11r5kPT1kZ6Wg&s',
      date: 'August 26, 2026',
      location: 'Mathura, Vrindavan, and nationwide',
      rituals: [
        'Midnight celebrations of birth',
        'Dahi Handi breaking competitions',
        'Temple decorations with flowers',
        'Bhajans and traditional dances',
        'Fasting until midnight',
        'Krishna Leela performances',
      ],
      significance:
          'Janmashtami celebrates the birth of Lord Krishna who taught the philosophy of Karma Yoga and Bhakti Yoga through the Bhagavad Gita. His life exemplifies divine love, wisdom, and the path to liberation.',
      popularity: 9.7,
      isFeatured: true,
      celebrationTips: [
        'Decorate home with flowers and lights',
        'Prepare 56 bhog (chappan bhog)',
        'Chant Krishna mantras 108 times',
        'Fast until midnight celebration',
        'Participate in Dahi Handi events',
        'Read Bhagavad Gita verses',
      ],
      templeEvents: [
        'Midnight Krishna Janma celebrations',
        'Dahi Handi competitions',
        'Cultural dance and drama',
        'Special 56 bhog offering',
        'All-night kirtan and bhajan',
        'Krishna Leela performances',
      ],
    ),
  ];

  FestivalBooking? _currentBooking;
  List<FestivalBooking> _bookings = [];

  List<Festival> get festivals => _festivals;
  FestivalBooking? get currentBooking => _currentBooking;
  List<FestivalBooking> get bookings => _bookings;

  // Festival Management Methods
  Festival getFestivalById(String id) {
    return _festivals.firstWhere((festival) => festival.id == id);
  }

  List<Festival> getUpcomingFestivals() {
    return _festivals.where((festival) => festival.isFeatured).toList();
  }

  List<Festival> getFestivalsByMonth(String month) {
    return _festivals.where((festival) {
      final dateParts = festival.date.split(' ');
      return dateParts[0] == month;
    }).toList();
  }

  // Booking Management Methods
  void createNewBooking({
    required String festivalId,
    required String festivalName,
    required DateTime selectedDate,
    required int numberOfPersons,
    required List<String> selectedServices,
  }) {
    _currentBooking = FestivalBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      festivalId: festivalId,
      festivalName: festivalName,
      selectedDate: selectedDate,
      numberOfPersons: numberOfPersons,
      selectedServices: selectedServices,
      createdAt: DateTime.now(),
      status: 'pending',
      bookingReference: 'FEST-${DateTime.now().millisecondsSinceEpoch}',
    );
    notifyListeners();
  }

  void updateNumberOfPersons(int persons) {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(numberOfPersons: persons);
      notifyListeners();
    }
  }

  void updateSelectedDate(DateTime date) {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(selectedDate: date);
      notifyListeners();
    }
  }

  void toggleService(String service) {
    if (_currentBooking != null) {
      final List<String> newServices = List.from(_currentBooking!.selectedServices);
      if (newServices.contains(service)) {
        newServices.remove(service);
      } else {
        newServices.add(service);
      }
      _currentBooking = _currentBooking!.copyWith(selectedServices: newServices);
      notifyListeners();
    }
  }

  void confirmBooking() {
    if (_currentBooking != null) {
      final confirmedBooking = _currentBooking!.copyWith(
        status: 'confirmed',
      );
      _bookings.add(confirmedBooking);
      _currentBooking = null;
      notifyListeners();
    }
  }

  void clearCurrentBooking() {
    _currentBooking = null;
    notifyListeners();
  }

  // Search festivals
  List<Festival> searchFestivals(String query) {
    if (query.isEmpty) return _festivals;
    return _festivals.where((festival) {
      return festival.name.toLowerCase().contains(query.toLowerCase()) ||
          festival.description.toLowerCase().contains(query.toLowerCase()) ||
          festival.location.toLowerCase().contains(query.toLowerCase()) ||
          festival.rituals.any((ritual) => ritual.toLowerCase().contains(query.toLowerCase()));
    }).toList();
  }

  // Get festivals by popularity
  List<Festival> getFestivalsByPopularity(double minPopularity) {
    return _festivals.where((festival) => festival.popularity >= minPopularity).toList();
  }

  // Add festival (admin functionality)
  void addFestival(Festival festival) {
    _festivals.add(festival);
    notifyListeners();
  }
}