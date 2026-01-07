// booking_provider.dart
import 'package:anand_dev/models/travel_options_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/temple_model.dart';

// Booking Models
enum TripStatus {
  upcoming,
  completed,
  cancelled,
}

class BookingTrip {
  final String id;
  final String bookingId;
  final String templeId;
  final String templeName;
  final String templeImage;
  final String location;
  final DateTime bookingDate;
  final String timeSlot;
  final int numberOfPersons;
  final double totalAmount;
  final TripStatus status;
  final DateTime? visitDate;
  final List<Map<String, dynamic>> devoteeDetails;
  final List<String> addOns;
  final String? cancellationReason;
  final DateTime? cancelledAt;

  BookingTrip({
    required this.id,
    required this.bookingId,
    required this.templeId,
    required this.templeName,
    required this.templeImage,
    required this.location,
    required this.bookingDate,
    required this.timeSlot,
    required this.numberOfPersons,
    required this.totalAmount,
    required this.status,
    this.visitDate,
    required this.devoteeDetails,
    required this.addOns,
    this.cancellationReason,
    this.cancelledAt,
  });

  String get formattedBookingDate {
    return DateFormat('MMM dd, yyyy').format(bookingDate);
  }

  String get formattedVisitDate {
    if (visitDate != null) {
      return DateFormat('MMM dd, yyyy').format(visitDate!);
    }
    return 'Not visited';
  }

  String get formattedTimeSlot => timeSlot;

  String get statusText {
    switch (status) {
      case TripStatus.upcoming:
        return 'Upcoming';
      case TripStatus.completed:
        return 'Completed';
      case TripStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get statusColor {
    switch (status) {
      case TripStatus.upcoming:
        return const Color(0xFF3B82F6); // Blue
      case TripStatus.completed:
        return const Color(0xFF10B981); // Green
      case TripStatus.cancelled:
        return const Color(0xFFEF4444); // Red
    }
  }

  IconData get statusIcon {
    switch (status) {
      case TripStatus.upcoming:
        return Icons.upcoming_outlined;
      case TripStatus.completed:
        return Icons.check_circle_outline;
      case TripStatus.cancelled:
        return Icons.cancel_outlined;
    }
  }

  bool get isUpcoming => status == TripStatus.upcoming;
  bool get isCompleted => status == TripStatus.completed;
  bool get isCancelled => status == TripStatus.cancelled;
}

// Add this missing SimpleBooking class
class SimpleBooking {
  final String id;
  final String templeId;
  final String templeName;
  final String darshanOptionId;
  final String darshanType;
  final DateTime date;
  final int numberOfPersons;
  final double amount;
  final DateTime bookingDate;
  final String status;
  final String? bookingReference;

  SimpleBooking({
    required this.id,
    required this.templeId,
    required this.templeName,
    required this.darshanOptionId,
    required this.darshanType,
    required this.date,
    required this.numberOfPersons,
    required this.amount,
    required this.bookingDate,
    this.status = 'confirmed',
    this.bookingReference,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'templeId': templeId,
      'templeName': templeName,
      'darshanOptionId': darshanOptionId,
      'darshanType': darshanType,
      'date': date.toIso8601String(),
      'numberOfPersons': numberOfPersons,
      'amount': amount,
      'bookingDate': bookingDate.toIso8601String(),
      'status': status,
      'bookingReference': bookingReference,
    };
  }
}

// Booking Models for Simple Bookings
class Booking {
  final String id;
  final String templeId;
  final String darshanOptionId;
  final String templeName;
  final DateTime date;
  final String timeSlot;
  final String darshanType;
  final int numberOfPersons;
  final double amount;
  final String status;
  final DateTime bookingDate;
  final String bookingReference;

  Booking({
    required this.id,
    required this.templeId,
    required this.darshanOptionId,
    required this.templeName,
    required this.date,
    required this.timeSlot,
    required this.darshanType,
    required this.numberOfPersons,
    required this.amount,
    required this.status,
    required this.bookingDate,
    required this.bookingReference,
  });

  Booking copyWith({
    String? id,
    String? templeId,
    String? darshanOptionId,
    String? templeName,
    DateTime? date,
    String? timeSlot,
    String? darshanType,
    int? numberOfPersons,
    double? amount,
    String? status,
    DateTime? bookingDate,
    String? bookingReference,
  }) {
    return Booking(
      id: id ?? this.id,
      templeId: templeId ?? this.templeId,
      darshanOptionId: darshanOptionId ?? this.darshanOptionId,
      templeName: templeName ?? this.templeName,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
      darshanType: darshanType ?? this.darshanType,
      numberOfPersons: numberOfPersons ?? this.numberOfPersons,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
      bookingReference: bookingReference ?? this.bookingReference,
    );
  }

  String get formattedDate => DateFormat('MMM d, yyyy').format(date);
  String get formattedBookingDate =>
      DateFormat('MMM d, yyyy').format(bookingDate);
  String get formattedTime => timeSlot;

  bool get isUpcoming => date.isAfter(DateTime.now()) && status == 'Confirmed';
  bool get isCompleted => status == 'Completed';
  bool get isCancelled => status == 'Cancelled';
  bool get isEditable {
    final now = DateTime.now();
    final hoursUntilBooking = date.difference(now).inHours;
    return isUpcoming && hoursUntilBooking > 24;
  }
}

// Booking Flow Models
enum AddOnType {
  accommodation,
  travel,
  specialPooja,
}

class AddOnItem {
  final AddOnType type;
  final String title;
  final String description;
  final double price;
  bool isSelected;

  AddOnItem({
    required this.type,
    required this.title,
    required this.description,
    required this.price,
    this.isSelected = false,
  });

  String get icon {
    switch (type) {
      case AddOnType.accommodation:
        return '🏨';
      case AddOnType.travel:
        return '🚗';
      case AddOnType.specialPooja:
        return '🕉️';
    }
  }
}

class BookingSlot {
  final String id;
  final DateTime date;
  final String timeSlot;
  final int capacity;
  final int booked;
  final bool isAvailable;

  BookingSlot({
    required this.id,
    required this.date,
    required this.timeSlot,
    required this.capacity,
    required this.booked,
    required this.isAvailable,
  });

  int get availableSlots => capacity - booked;
  double get availabilityPercentage => (availableSlots / capacity) * 100;

  String get availabilityStatus {
    if (availableSlots <= 0) return 'Fully Booked';
    if (availabilityPercentage < 20) return 'Limited Slots';
    if (availabilityPercentage < 50) return 'Filling Fast';
    return 'Available';
  }
}

class DevoteeInfo {
  String fullName;
  int age;
  String? idProofType;
  String? idProofNumber;

  DevoteeInfo({
    required this.fullName,
    required this.age,
    this.idProofType,
    this.idProofNumber,
  });

  DevoteeInfo copyWith({
    String? fullName,
    int? age,
    String? idProofType,
    String? idProofNumber,
  }) {
    return DevoteeInfo(
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      idProofType: idProofType ?? this.idProofType,
      idProofNumber: idProofNumber ?? this.idProofNumber,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'age': age,
      'idProofType': idProofType,
      'idProofNumber': idProofNumber,
    };
  }
}

class BookingSummary {
  final double baseFare;
  final List<AddOnItem> selectedAddOns;
  final double taxRate = 0.18; // 18% GST
  final double convenienceFee = 50.0;

  BookingSummary({
    required this.baseFare,
    required this.selectedAddOns,
  });

  double get addOnsTotal {
    return selectedAddOns
        .where((addOn) => addOn.isSelected)
        .fold(0.0, (sum, addOn) => sum + addOn.price);
  }

  double get subTotal => baseFare + addOnsTotal;
  double get taxAmount => subTotal * taxRate;
  double get totalAmount => subTotal + taxAmount + convenienceFee;

  List<Map<String, dynamic>> get fareBreakdown {
    return [
      {'label': 'Base Fare', 'amount': baseFare},
      ...selectedAddOns.where((addOn) => addOn.isSelected).map((addOn) => {
            'label': addOn.title,
            'amount': addOn.price,
          }),
      {'label': 'Taxes (${(taxRate * 100).toInt()}% GST)', 'amount': taxAmount},
      {'label': 'Convenience Fee', 'amount': convenienceFee},
      {'label': 'Total Amount', 'amount': totalAmount, 'isTotal': true},
    ];
  }
}

// Main Provider
class BookingProvider with ChangeNotifier {
  // ========== Booking Flow State ==========
  DateTime _selectedDate = DateTime.now();
  BookingSlot? _selectedSlot;
  List<DevoteeInfo> _devotees = [];
  List<AddOnItem> _availableAddOns = [];
  List<BookingSlot> _availableSlots = [];
  double _baseFare = 500.0;

  // ========== Trip List (Planning Phase) ==========
  List<Temple> _tripList = [];

  // ========== Completed Bookings ==========
  List<Booking> _bookings = [];

  // ========== Simple Bookings (For Travel) ==========
  List<SimpleBooking> _simpleBookings = []; // Add this line

  // ========== Trip Bookings (Detailed) ==========
  List<BookingTrip> _trips = [];

  // ========== Travel Bookings ==========
  List<TravelBooking> _travelBookings = []; // Add this line for TravelBooking

  // ========== Getters ==========
  DateTime get selectedDate => _selectedDate;
  BookingSlot? get selectedSlot => _selectedSlot;
  List<DevoteeInfo> get devotees => _devotees;
  List<AddOnItem> get addOns => _availableAddOns;
  List<AddOnItem> get availableAddOns => _availableAddOns;
  List<BookingSlot> get availableSlots => _availableSlots;
  double get baseFare => _baseFare;
  List<Temple> get tripList => _tripList;
  List<Booking> get bookings => _bookings;
  List<SimpleBooking> get simpleBookings => _simpleBookings; // Add this getter
  List<BookingTrip> get trips => _trips;
  List<TravelBooking> get travelBookings => _travelBookings; // Add this getter

  // Base fare per person
  final double baseFarePerPerson = 1000.00;

  BookingProvider() {
    _initializeAddOns();
    _initializeSlots();
    _initializeBookings();
    _initializeSimpleBookings(); // Add this
    _initializeTrips();
    _initializeTravelBookings(); // Add this

    // Add at least one devotee by default for booking flow
    _devotees.add(DevoteeInfo(fullName: '', age: 0));
  }

  // ========== Initialize Methods ==========
  void _initializeAddOns() {
    _availableAddOns = [
      AddOnItem(
        type: AddOnType.accommodation,
        title: 'Standard Accommodation',
        description: '2 nights stay with basic amenities',
        price: 1500.00,
      ),
      AddOnItem(
        type: AddOnType.accommodation,
        title: 'Premium Accommodation',
        description: '3 nights stay with AC and food',
        price: 2500.00,
      ),
      AddOnItem(
        type: AddOnType.accommodation,
        title: 'Deluxe Accommodation',
        description: '2 nights stay in temple guest house',
        price: 2500.0,
      ),
      AddOnItem(
        type: AddOnType.accommodation,
        title: 'Premium Accommodation (Deluxe)',
        description: '2 nights in premium guest house with meals',
        price: 4500.0,
      ),
      AddOnItem(
        type: AddOnType.travel,
        title: 'Local Transport (Basic)',
        description: 'Pickup & drop from nearest station',
        price: 500.00,
      ),
      AddOnItem(
        type: AddOnType.travel,
        title: 'Local Transport (Premium)',
        description: 'Pickup & drop from nearest station/airport',
        price: 1500.0,
      ),
      AddOnItem(
        type: AddOnType.travel,
        title: 'Guided Tour',
        description: 'Local guide for temple tour',
        price: 800.0,
      ),
      AddOnItem(
        type: AddOnType.specialPooja,
        title: 'Special Aarti',
        description: 'Participate in special evening aarti',
        price: 300.00,
      ),
      AddOnItem(
        type: AddOnType.specialPooja,
        title: 'Prasad Kit',
        description: 'Special prasad and holy items',
        price: 200.00,
      ),
      AddOnItem(
        type: AddOnType.specialPooja,
        title: 'Special Abhishekam',
        description: 'Personal abhishekam with priest',
        price: 2000.0,
      ),
      AddOnItem(
        type: AddOnType.specialPooja,
        title: 'Archana with Prasad',
        description: 'Special archana with temple prasad',
        price: 1000.0,
      ),
    ];
  }

  // Add this method to your existing BookingProvider class
  String createBookingId() {
    final now = DateTime.now();
    final timestamp = now.millisecondsSinceEpoch.toString().substring(8);
    final random = DateTime.now().microsecondsSinceEpoch % 10000;
    return 'BOOK-$timestamp-$random';
  }

  void _initializeSlots() {
    final timeSlots = [
      '06:00 AM',
      '09:00 AM',
      '12:00 PM',
      '03:00 PM',
      '06:00 PM'
    ];
    _availableSlots = timeSlots.map((slot) {
      final random = DateTime.now().microsecondsSinceEpoch % 100;
      final capacity = 50;
      final booked = random % (capacity + 1);

      return BookingSlot(
        id: '${DateFormat('yyyyMMdd').format(_selectedDate)}_$slot',
        date: _selectedDate,
        timeSlot: slot,
        capacity: capacity,
        booked: booked,
        isAvailable: booked < capacity,
      );
    }).toList();
  }

  void _initializeBookings() {
    _bookings = [
      Booking(
        id: 'BOOK001',
        templeName: 'Tirupati Balaji Temple',
        date: DateTime.now().add(const Duration(days: 7)),
        timeSlot: '08:00 AM - 09:00 AM',
        darshanType: 'Special Entry Darshan',
        numberOfPersons: 2,
        amount: 600.0,
        status: 'Confirmed',
        bookingDate: DateTime.now().subtract(const Duration(days: 2)),
        templeId: '1',
        darshanOptionId: '2',
        bookingReference: 'BKG12345678',
      ),
      Booking(
        id: 'BOOK002',
        templeName: 'Siddhivinayak Temple',
        date: DateTime.now().add(const Duration(days: 14)),
        timeSlot: '10:00 AM - 11:00 AM',
        darshanType: 'General Darshan',
        numberOfPersons: 1,
        amount: 0.0,
        status: 'Confirmed',
        bookingDate: DateTime.now().subtract(const Duration(days: 5)),
        templeId: '2',
        darshanOptionId: '4',
        bookingReference: 'BKG87654321',
      ),
      Booking(
        id: 'BOOK003',
        templeName: 'Jagannath Temple',
        date: DateTime.now().subtract(const Duration(days: 30)),
        timeSlot: '04:00 PM - 05:00 PM',
        darshanType: 'General Darshan',
        numberOfPersons: 3,
        amount: 0.0,
        status: 'Completed',
        bookingDate: DateTime.now().subtract(const Duration(days: 45)),
        templeId: '3',
        darshanOptionId: '6',
        bookingReference: 'BKG11223344',
      ),
      Booking(
        id: 'BOOK004',
        templeName: 'Meenakshi Temple',
        date: DateTime.now().subtract(const Duration(days: 10)),
        timeSlot: '09:00 AM - 10:00 AM',
        darshanType: 'Special Darshan',
        numberOfPersons: 2,
        amount: 500.0,
        status: 'Cancelled',
        bookingDate: DateTime.now().subtract(const Duration(days: 20)),
        templeId: '4',
        darshanOptionId: '7',
        bookingReference: 'BKG44332211',
      ),
    ];
  }

  // Add this initialization method
  void _initializeSimpleBookings() {
    _simpleBookings = [
      SimpleBooking(
        id: 'BOOK001',
        templeId: '1',
        templeName: 'Tirupati Balaji Temple',
        darshanOptionId: '2',
        darshanType: 'Special Entry Darshan',
        date: DateTime.now().add(const Duration(days: 7)),
        numberOfPersons: 2,
        amount: 600.0,
        bookingDate: DateTime.now().subtract(const Duration(days: 2)),
        status: 'confirmed',
        bookingReference: 'BK${DateTime.now().millisecondsSinceEpoch ~/ 1000}',
      ),
      SimpleBooking(
        id: 'BOOK002',
        templeId: '2',
        templeName: 'Siddhivinayak Temple',
        darshanOptionId: '4',
        darshanType: 'General Darshan',
        date: DateTime.now().add(const Duration(days: 14)),
        numberOfPersons: 1,
        amount: 0.0,
        bookingDate: DateTime.now().subtract(const Duration(days: 5)),
        status: 'confirmed',
        bookingReference:
            'BK${DateTime.now().millisecondsSinceEpoch ~/ 1000 + 1}',
      ),
    ];
  }

  // Add this initialization method for travel bookings
  void _initializeTravelBookings() {
    // Initialize with empty list, can add sample data if needed
    _travelBookings = [];
  }

  // ========== TRAVEL BOOKING METHODS ==========
  void addTravelBooking({
    required String templeId,
    required String templeName,
    required TravelOption travelOption,
    required DateTime travelDate,
    required int numberOfPersons,
    required double totalAmount,
  }) {
    // Generate unique ID for travel booking
    final bookingId = DateTime.now().millisecondsSinceEpoch.toString();

    // Generate booking reference
    final bookingReference =
        'TRV${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

    // Create a travel booking
    final travelBooking = TravelBooking(
      id: bookingId,
      templeId: templeId,
      templeName: templeName,
      travelOption: travelOption,
      travelDate: travelDate,
      numberOfPersons: numberOfPersons,
      totalAmount: totalAmount,
      bookingDate: DateTime.now(),
      bookingReference: bookingReference,
    );

    // Add to travel bookings list
    _travelBookings.add(travelBooking);

    // Also create a simple booking for compatibility
    final simpleBooking = SimpleBooking(
      id: bookingId,
      templeId: templeId,
      templeName: templeName,
      darshanOptionId: travelOption.id,
      darshanType: 'Travel - ${travelOption.title}',
      date: travelDate,
      numberOfPersons: numberOfPersons,
      amount: totalAmount,
      bookingDate: DateTime.now(),
      status: 'confirmed',
      bookingReference: bookingReference,
    );

    _simpleBookings.add(simpleBooking);

    // Also create a detailed trip
    final tripId = DateTime.now().millisecondsSinceEpoch.toString();

    // Note: You'll need to get temple image and location from temple data
    final trip = BookingTrip(
      id: tripId,
      bookingId: bookingReference,
      templeId: templeId,
      templeName: templeName,
      templeImage: '', // Get this from temple data
      location: '', // Get this from temple data
      bookingDate: DateTime.now(),
      timeSlot: 'Travel - ${travelOption.title}',
      numberOfPersons: numberOfPersons,
      totalAmount: totalAmount,
      status: TripStatus.upcoming,
      visitDate: travelDate,
      devoteeDetails: [
        {'name': 'Travel Booking', 'age': 0}
      ],
      addOns: [travelOption.title, 'Travel Package'],
    );

    _trips.add(trip);

    // Notify listeners
    notifyListeners();

    // Print for debugging
    print('Travel booking added: ${travelBooking.toMap()}');
    print('Simple booking added: ${simpleBooking.toMap()}');
    print('Travel trip created: $tripId');
  }

  // Helper method to get travel booking by ID
  TravelBooking? getTravelBookingById(String bookingId) {
    try {
      return _travelBookings.firstWhere((booking) => booking.id == bookingId);
    } catch (e) {
      return null;
    }
  }

  // Cancel travel booking
  void cancelTravelBooking(String bookingId) {
    // Remove from travel bookings
    _travelBookings.removeWhere((booking) => booking.id == bookingId);

    // Remove from simple bookings
    _simpleBookings.removeWhere((booking) => booking.id == bookingId);

    // Update trip status to cancelled
    final tripIndex = _trips.indexWhere((trip) => trip.bookingId == bookingId);
    if (tripIndex != -1) {
      final trip = _trips[tripIndex];
      _trips[tripIndex] = BookingTrip(
        id: trip.id,
        bookingId: trip.bookingId,
        templeId: trip.templeId,
        templeName: trip.templeName,
        templeImage: trip.templeImage,
        location: trip.location,
        bookingDate: trip.bookingDate,
        timeSlot: trip.timeSlot,
        numberOfPersons: trip.numberOfPersons,
        totalAmount: trip.totalAmount,
        status: TripStatus.cancelled,
        visitDate: trip.visitDate,
        devoteeDetails: trip.devoteeDetails,
        addOns: trip.addOns,
        cancellationReason: 'Cancelled by user',
        cancelledAt: DateTime.now(),
      );
    }

    notifyListeners();
  }

  void _initializeTrips() {
    _trips = [
      BookingTrip(
        id: '1',
        bookingId: 'BOOK-001',
        templeId: '1',
        templeName: 'Tirupati Balaji Temple',
        templeImage:
            'https://media.istockphoto.com/id/1268716417/photo/misty-tirupathi.jpg?s=612x612&w=0&k=20&c=6tcFZEteaY9mOhZADzIRo8b8NmUqCEmsO6ZIgbfjGW0=',
        location: 'Tirupati, Andhra Pradesh',
        bookingDate: DateTime.now().add(const Duration(days: 5)),
        timeSlot: '08:00 AM - 09:00 AM',
        numberOfPersons: 2,
        totalAmount: 600.0,
        status: TripStatus.upcoming,
        visitDate: null,
        devoteeDetails: [
          {'name': 'Rahul Sharma', 'age': 35},
          {'name': 'Priya Sharma', 'age': 32},
        ],
        addOns: ['Special Darshan', 'Prasadam'],
      ),
      BookingTrip(
        id: '2',
        bookingId: 'BOOK-002',
        templeId: '2',
        templeName: 'Kashi Vishwanath',
        templeImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHohi7Dia5bJ9UTr0U8TTUBDMyM2H0JRJUrQ&s',
        location: 'Varanasi, Uttra Pradesh',
        bookingDate: DateTime.now().add(const Duration(days: 10)),
        timeSlot: '10:00 AM - 11:00 AM',
        numberOfPersons: 1,
        totalAmount: 0.0,
        status: TripStatus.upcoming,
        visitDate: null,
        devoteeDetails: [
          {'name': 'Amit Patel', 'age': 28},
        ],
        addOns: ['General Darshan'],
      ),
      BookingTrip(
        id: '3',
        bookingId: 'BOOK-003',
        templeId: '3',
        templeName: 'Jagannath Temple',
        templeImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmItExy56TBhg3zu3QQ1bYf-tpU5_o5DkGxg&s',
        location: 'Puri, Odisha',
        bookingDate: DateTime.now().subtract(const Duration(days: 15)),
        timeSlot: '04:00 PM - 05:00 PM',
        numberOfPersons: 3,
        totalAmount: 0.0,
        status: TripStatus.completed,
        visitDate: DateTime.now().subtract(const Duration(days: 12)),
        devoteeDetails: [
          {'name': 'Rajesh Kumar', 'age': 45},
          {'name': 'Sunita Kumar', 'age': 42},
          {'name': 'Rohan Kumar', 'age': 15},
        ],
        addOns: ['General Darshan', 'Prasadam'],
      ),
      BookingTrip(
        id: '4',
        bookingId: 'BOOK-004',
        templeId: '4',
        templeName: 'Golden Temple',
        templeImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSB3JfJEoZz14A2S8qaMFDMDyN8tTZO4IX2dw&s',
        location: 'Amritsar, Punjab',
        bookingDate: DateTime.now().subtract(const Duration(days: 30)),
        timeSlot: '06:00 AM - 07:00 AM',
        numberOfPersons: 2,
        totalAmount: 500.0,
        status: TripStatus.cancelled,
        visitDate: null,
        cancellationReason: 'Travel restrictions',
        cancelledAt: DateTime.now().subtract(const Duration(days: 28)),
        devoteeDetails: [
          {'name': 'Simran Singh', 'age': 29},
          {'name': 'Harpreet Singh', 'age': 32},
        ],
        addOns: ['Langar', 'Prasadam'],
      ),
    ];
  }

  // ========== Booking Flow Methods ==========

  // Set selected date for booking flow
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    _regenerateSlotsForDate(date);
    _selectedSlot = null; // Reset selected slot
    notifyListeners();
  }

  void _regenerateSlotsForDate(DateTime date) {
    final timeSlots = [
      '06:00 AM',
      '09:00 AM',
      '12:00 PM',
      '03:00 PM',
      '06:00 PM'
    ];
    _availableSlots = timeSlots.map((slot) {
      final random = date.millisecondsSinceEpoch % 100;
      final capacity = 50;
      final booked = random % (capacity + 1);

      return BookingSlot(
        id: '${DateFormat('yyyyMMdd').format(date)}_$slot',
        date: date,
        timeSlot: slot,
        capacity: capacity,
        booked: booked,
        isAvailable: booked < capacity,
      );
    }).toList();
  }

  // Get available slots for booking flow
  List<BookingSlot> getAvailableSlots() {
    final now = DateTime.now();
    final slots = <BookingSlot>[];

    for (int i = 0; i < 30; i++) {
      final date = now.add(Duration(days: i));

      slots.add(BookingSlot(
        id: '${date.millisecondsSinceEpoch}_morning',
        date: date,
        timeSlot: '06:00 AM - 09:00 AM',
        capacity: 200,
        booked: date.weekday == 6 || date.weekday == 7 ? 180 : 120,
        isAvailable: true,
      ));

      slots.add(BookingSlot(
        id: '${date.millisecondsSinceEpoch}_afternoon',
        date: date,
        timeSlot: '11:00 AM - 02:00 PM',
        capacity: 150,
        booked: date.weekday == 6 || date.weekday == 7 ? 140 : 90,
        isAvailable: true,
      ));

      slots.add(BookingSlot(
        id: '${date.millisecondsSinceEpoch}_evening',
        date: date,
        timeSlot: '04:00 PM - 07:00 PM',
        capacity: 180,
        booked: date.weekday == 6 || date.weekday == 7 ? 170 : 110,
        isAvailable: true,
      ));
    }

    return slots;
  }

  void selectSlot(BookingSlot slot) {
    _selectedSlot = slot;
    notifyListeners();
  }

  // Devotee management
  void addDevotee() {
    _devotees.add(DevoteeInfo(fullName: '', age: 0));
    notifyListeners();
  }

  void updateDevotee(int index, DevoteeInfo devotee) {
    if (index >= 0 && index < _devotees.length) {
      _devotees[index] = devotee;
      notifyListeners();
    }
  }

  void removeDevotee(int index) {
    if (_devotees.length > 1 && index >= 0 && index < _devotees.length) {
      _devotees.removeAt(index);
      notifyListeners();
    }
  }

  // Add-on management
  void toggleAddOn(AddOnItem addOn) {
    final index =
        _availableAddOns.indexWhere((item) => item.title == addOn.title);
    if (index != -1) {
      _availableAddOns[index].isSelected = !_availableAddOns[index].isSelected;
      notifyListeners();
    }
  }

  void toggleAddOnByIndex(int index) {
    if (index >= 0 && index < _availableAddOns.length) {
      _availableAddOns[index].isSelected = !_availableAddOns[index].isSelected;
      notifyListeners();
    }
  }

  List<AddOnItem> get selectedAddOns {
    return _availableAddOns.where((addOn) => addOn.isSelected).toList();
  }

  // Booking summary - for booking flow
  BookingSummary? get bookingSummary {
    if (_selectedSlot == null) return null;
    return BookingSummary(
      baseFare: baseFarePerPerson * _devotees.length,
      selectedAddOns: selectedAddOns,
    );
  }

  // Form validation
  bool validateForm() {
    // Check if slot is selected
    if (_selectedSlot == null) {
      return false;
    }

    // Check if all devotees have required info
    for (var devotee in _devotees) {
      if (devotee.fullName.isEmpty || devotee.age <= 0) {
        return false;
      }
    }

    return true;
  }

  // Clear booking flow
  void clearBookingFlow() {
    _selectedDate = DateTime.now();
    _selectedSlot = null;
    _devotees = [DevoteeInfo(fullName: '', age: 0)];
    _regenerateSlotsForDate(_selectedDate);

    // Reset add-ons
    for (var addOn in _availableAddOns) {
      addOn.isSelected = false;
    }

    notifyListeners();
  }

  // ========== Trip List Methods (Planning Phase) ==========
  void addToTrip(Temple temple) {
    if (!_tripList.any((t) => t.id == temple.id)) {
      _tripList.add(temple);
      notifyListeners();
    }
  }

  void removeFromTrip(String templeId) {
    _tripList.removeWhere((temple) => temple.id == templeId);
    notifyListeners();
  }

  void clearTripList() {
    _tripList.clear();
    notifyListeners();
  }

  // ========== Booking Methods ==========
  void bookDarshan({
    required String templeId,
    required String darshanOptionId,
    required DateTime date,
    required String timeSlot,
    required int numberOfPersons,
    required String templeName,
    required String darshanType,
    required double amount,
  }) {
    final booking = Booking(
        id: 'BOOK${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        templeName: templeName,
        date: date,
        timeSlot: timeSlot,
        darshanType: darshanType,
        numberOfPersons: numberOfPersons,
        amount: amount,
        status: 'Confirmed',
        bookingDate: DateTime.now(),
        templeId: templeId,
        darshanOptionId: darshanOptionId,
        bookingReference: 'BKG${DateTime.now().millisecondsSinceEpoch}');

    _bookings.add(booking);
    _bookings.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  void cancelBooking(String bookingId) {
    final bookingIndex =
        _bookings.indexWhere((booking) => booking.id == bookingId);
    if (bookingIndex != -1) {
      final booking = _bookings[bookingIndex];
      _bookings[bookingIndex] = booking.copyWith(status: 'Cancelled');
      notifyListeners();
    }
  }

  void completeBooking(String bookingId) {
    final bookingIndex =
        _bookings.indexWhere((booking) => booking.id == bookingId);
    if (bookingIndex != -1) {
      final booking = _bookings[bookingIndex];
      _bookings[bookingIndex] = booking.copyWith(status: 'Completed');
      notifyListeners();
    }
  }

  // ========== Trip Management Methods ==========
  List<BookingTrip> get upcomingTrips {
    return _trips.where((trip) => trip.status == TripStatus.upcoming).toList();
  }

  List<BookingTrip> get completedTrips {
    return _trips.where((trip) => trip.status == TripStatus.completed).toList();
  }

  List<BookingTrip> get cancelledTrips {
    return _trips.where((trip) => trip.status == TripStatus.cancelled).toList();
  }

  BookingTrip? getTripById(String id) {
    try {
      return _trips.firstWhere((trip) => trip.id == id);
    } catch (e) {
      return null;
    }
  }

  void cancelTrip(String tripId, String reason) {
    final index = _trips.indexWhere((trip) => trip.id == tripId);
    if (index != -1) {
      _trips[index] = BookingTrip(
        id: _trips[index].id,
        bookingId: _trips[index].bookingId,
        templeId: _trips[index].templeId,
        templeName: _trips[index].templeName,
        templeImage: _trips[index].templeImage,
        location: _trips[index].location,
        bookingDate: _trips[index].bookingDate,
        timeSlot: _trips[index].timeSlot,
        numberOfPersons: _trips[index].numberOfPersons,
        totalAmount: _trips[index].totalAmount,
        status: TripStatus.cancelled,
        visitDate: _trips[index].visitDate,
        devoteeDetails: _trips[index].devoteeDetails,
        addOns: _trips[index].addOns,
        cancellationReason: reason,
        cancelledAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void markTripAsCompleted(String tripId) {
    final index = _trips.indexWhere((trip) => trip.id == tripId);
    if (index != -1) {
      _trips[index] = BookingTrip(
        id: _trips[index].id,
        bookingId: _trips[index].bookingId,
        templeId: _trips[index].templeId,
        templeName: _trips[index].templeName,
        templeImage: _trips[index].templeImage,
        location: _trips[index].location,
        bookingDate: _trips[index].bookingDate,
        timeSlot: _trips[index].timeSlot,
        numberOfPersons: _trips[index].numberOfPersons,
        totalAmount: _trips[index].totalAmount,
        status: TripStatus.completed,
        visitDate: DateTime.now(),
        devoteeDetails: _trips[index].devoteeDetails,
        addOns: _trips[index].addOns,
        cancellationReason: _trips[index].cancellationReason,
        cancelledAt: _trips[index].cancelledAt,
      );
      notifyListeners();
    }
  }

  // Create a detailed trip from booking flow
  Future<BookingTrip> createTripFromBooking({
    required Temple temple,
    required BookingSlot slot,
    required List<DevoteeInfo> devotees,
    required double totalAmount,
    required List<String> selectedAddOnNames,
  }) async {
    final trip = BookingTrip(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      bookingId:
          'BOOK-${DateTime.now().millisecondsSinceEpoch.toString().substring(9)}',
      templeId: temple.id,
      templeName: temple.name,
      templeImage: temple.images.isNotEmpty ? temple.images.first : '',
      location: temple.location,
      bookingDate: slot.date,
      timeSlot: slot.timeSlot,
      numberOfPersons: devotees.length,
      totalAmount: totalAmount,
      status: TripStatus.upcoming,
      visitDate: null,
      devoteeDetails: devotees
          .map((devotee) => {
                'name': devotee.fullName,
                'age': devotee.age,
                'idProof': devotee.idProofType,
              })
          .toList(),
      addOns: selectedAddOnNames,
    );

    _trips.add(trip);
    notifyListeners();
    return trip;
  }

  // Submit booking for booking flow
  Future<bool> submitBooking() async {
    if (!validateForm()) return false;

    // Here you would typically make API call
    print('Booking submitted!');
    print('Date: ${DateFormat('dd-MMM-yyyy').format(_selectedDate)}');
    print('Time Slot: ${_selectedSlot!.timeSlot}');
    print('Devotees: ${_devotees.length}');
    print('Total Amount: ₹${bookingSummary!.totalAmount.toStringAsFixed(2)}');

    // Reset form after successful submission
    clearBookingFlow();

    return true;
  }

  // Confirmation method for trips
  Future<bool> confirmBooking() async {
    await Future.delayed(const Duration(seconds: 2));
    clearBookingFlow();
    return true;
  }

  // ========== Stats ==========
  Map<String, dynamic> getBookingStats() {
    final total = _bookings.length;
    final upcoming = _bookings.where((b) => b.isUpcoming).length;
    final completed = _bookings.where((b) => b.isCompleted).length;
    final cancelled = _bookings.where((b) => b.isCancelled).length;
    final totalSpent =
        _bookings.fold(0.0, (sum, booking) => sum + booking.amount);

    return {
      'total': total,
      'upcoming': upcoming,
      'completed': completed,
      'cancelled': cancelled,
      'totalSpent': totalSpent,
    };
  }

  Map<String, dynamic> getTripStats() {
    final total = _trips.length;
    final upcoming = _trips.where((t) => t.isUpcoming).length;
    final completed = _trips.where((t) => t.isCompleted).length;
    final cancelled = _trips.where((t) => t.isCancelled).length;
    final totalSpent = _trips.fold(0.0, (sum, trip) => sum + trip.totalAmount);

    return {
      'total': total,
      'upcoming': upcoming,
      'completed': completed,
      'cancelled': cancelled,
      'totalSpent': totalSpent,
    };
  }

  // ========== SIMPLE BOOKING METHODS ==========
  void addBooking({
    required String templeId,
    required String darshanOptionId,
    required DateTime date,
    required int numberOfPersons,
    required String templeName,
    required String darshanType,
    required double amount,
    
  }) {
    // Generate a unique ID for the booking
    final bookingId = DateTime.now().millisecondsSinceEpoch.toString();

    // Generate booking reference
    final bookingReference =
        'BK${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

    // Create new simple booking
    final newBooking = SimpleBooking(
      id: bookingId,
      templeId: templeId,
      templeName: templeName,
      darshanOptionId: darshanOptionId,
      darshanType: darshanType,
      date: date,
      numberOfPersons: numberOfPersons,
      amount: amount,
      bookingDate: DateTime.now(),
      bookingReference: bookingReference,
      status: 'confirmed',
    );

    // Add to simple bookings list
    _simpleBookings.add(newBooking);

    // Also create a Booking (legacy) for compatibility
    final legacyBooking = Booking(
      id: bookingId,
      templeId: templeId,
      darshanOptionId: darshanOptionId,
      templeName: templeName,
      date: date,
      timeSlot: 'General', // Default time slot
      darshanType: darshanType,
      numberOfPersons: numberOfPersons,
      amount: amount,
      status: 'Confirmed',
      bookingDate: DateTime.now(),
      bookingReference: bookingReference,
    );

    _bookings.add(legacyBooking);

    // Also create a detailed trip for consistency
    final tripId = DateTime.now().millisecondsSinceEpoch.toString();

    // Get temple data for the trip (you might need to pass this from UI)
    // For now, we'll use empty strings for image and location
    final trip = BookingTrip(
      id: tripId,
      bookingId: bookingReference,
      templeId: templeId,
      templeName: templeName,
      templeImage: '', // You'll need to get this from temple data
      location: '', // You'll need to get this from temple data
      bookingDate: DateTime.now(),
      timeSlot: 'General',
      numberOfPersons: numberOfPersons,
      totalAmount: amount,
      status: TripStatus.upcoming,
      visitDate: null,
      devoteeDetails: [
        {'name': 'Booking', 'age': 0}
      ],
      addOns: [darshanType],
    );

    _trips.add(trip);

    // Notify listeners
    notifyListeners();

    // Print for debugging
    print('Booking added: ${newBooking.toMap()}');
    print('Legacy booking added: $bookingId');
    print('Trip created: $tripId');
  }

// Get simple bookings by temple ID
  List<SimpleBooking> getSimpleBookingsByTemple(String templeId) {
    return _simpleBookings
        .where((booking) => booking.templeId == templeId)
        .toList();
  }

// Get simple booking by ID
  SimpleBooking? getSimpleBookingById(String bookingId) {
    try {
      return _simpleBookings.firstWhere((booking) => booking.id == bookingId);
    } catch (e) {
      return null;
    }
  }

// Cancel a simple booking
  void cancelSimpleBooking(String bookingId) {
    final index =
        _simpleBookings.indexWhere((booking) => booking.id == bookingId);
    if (index != -1) {
      // Update simple booking status
      final simpleBooking = _simpleBookings[index];
      _simpleBookings[index] = SimpleBooking(
        id: simpleBooking.id,
        templeId: simpleBooking.templeId,
        templeName: simpleBooking.templeName,
        darshanOptionId: simpleBooking.darshanOptionId,
        darshanType: simpleBooking.darshanType,
        date: simpleBooking.date,
        numberOfPersons: simpleBooking.numberOfPersons,
        amount: simpleBooking.amount,
        bookingDate: simpleBooking.bookingDate,
        status: 'cancelled',
        bookingReference: simpleBooking.bookingReference,
      );

      // Update legacy booking
      final legacyIndex =
          _bookings.indexWhere((booking) => booking.id == bookingId);
      if (legacyIndex != -1) {
        final legacyBooking = _bookings[legacyIndex];
        _bookings[legacyIndex] = legacyBooking.copyWith(status: 'Cancelled');
      }

      // Update trip status
      final tripIndex = _trips.indexWhere(
          (trip) => trip.bookingId == simpleBooking.bookingReference);
      if (tripIndex != -1) {
        final trip = _trips[tripIndex];
        _trips[tripIndex] = BookingTrip(
          id: trip.id,
          bookingId: trip.bookingId,
          templeId: trip.templeId,
          templeName: trip.templeName,
          templeImage: trip.templeImage,
          location: trip.location,
          bookingDate: trip.bookingDate,
          timeSlot: trip.timeSlot,
          numberOfPersons: trip.numberOfPersons,
          totalAmount: trip.totalAmount,
          status: TripStatus.cancelled,
          visitDate: trip.visitDate,
          devoteeDetails: trip.devoteeDetails,
          addOns: trip.addOns,
          cancellationReason: 'Cancelled by user',
          cancelledAt: DateTime.now(),
        );
      }

      notifyListeners();
    }
  }

  // ========== Utility Methods ==========
  List<Booking> get upcomingBookings {
    return _bookings.where((booking) => booking.isUpcoming).toList();
  }

  List<Booking> get completedBookings {
    return _bookings.where((booking) => booking.isCompleted).toList();
  }

  List<Booking> get cancelledBookings {
    return _bookings.where((booking) => booking.isCancelled).toList();
  }
}
