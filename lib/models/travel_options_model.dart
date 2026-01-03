// models/travel_option_model.dart
class TravelOption {
  final String id;
  final String title;
  final String description;
  final String duration;
  final double price;
  final List<String> advantages;
  final String icon;
  final TravelType type;
  final List<String> inclusions;

  TravelOption({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.price,
    required this.advantages,
    required this.icon,
    required this.type,
    this.inclusions = const [],
  });

  factory TravelOption.fromMap(Map<String, dynamic> map) {
    return TravelOption(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      duration: map['duration'] ?? '',
      price: map['price']?.toDouble() ?? 0.0,
      advantages: List<String>.from(map['advantages'] ?? []),
      icon: map['icon'] ?? '',
      type: TravelType.values.firstWhere(
        (e) => e.name == (map['type'] ?? 'bus'),
        orElse: () => TravelType.bus,
      ),
      inclusions: List<String>.from(map['inclusions'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'duration': duration,
      'price': price,
      'advantages': advantages,
      'icon': icon,
      'type': type.name,
      'inclusions': inclusions,
    };
  }
}

enum TravelType {
  bus,
  train,
  flight,
  taxi,
}

// Travel Booking Model
class TravelBooking {
  final String id;
  final String templeId;
  final String templeName;
  final TravelOption travelOption;
  final DateTime travelDate;
  final int numberOfPersons;
  final double totalAmount;
  final BookingStatus status;
  final DateTime bookingDate;
  final String? bookingReference;

  TravelBooking({
    required this.id,
    required this.templeId,
    required this.templeName,
    required this.travelOption,
    required this.travelDate,
    required this.numberOfPersons,
    required this.totalAmount,
    this.status = BookingStatus.pending,
    required this.bookingDate,
    this.bookingReference,
  });

  TravelBooking copyWith({
    String? id,
    String? templeId,
    String? templeName,
    TravelOption? travelOption,
    DateTime? travelDate,
    int? numberOfPersons,
    double? totalAmount,
    BookingStatus? status,
    DateTime? bookingDate,
    String? bookingReference,
  }) {
    return TravelBooking(
      id: id ?? this.id,
      templeId: templeId ?? this.templeId,
      templeName: templeName ?? this.templeName,
      travelOption: travelOption ?? this.travelOption,
      travelDate: travelDate ?? this.travelDate,
      numberOfPersons: numberOfPersons ?? this.numberOfPersons,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
      bookingReference: bookingReference ?? this.bookingReference,
    );
  }



  factory TravelBooking.fromMap(Map<String, dynamic> map) {
    return TravelBooking(
      id: map['id'] ?? '',
      templeId: map['templeId'] ?? '',
      templeName: map['templeName'] ?? '',
      travelOption: TravelOption.fromMap(map['travelOption'] ?? {}),
      travelDate: DateTime.parse(map['travelDate']),
      numberOfPersons: map['numberOfPersons'] ?? 1,
      totalAmount: map['totalAmount']?.toDouble() ?? 0.0,
      status: BookingStatus.values.firstWhere(
        (e) => e.name == (map['status'] ?? 'pending'),
        orElse: () => BookingStatus.pending,
      ),
      bookingDate: DateTime.parse(map['bookingDate']),
      bookingReference: map['bookingReference'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'templeId': templeId,
      'templeName': templeName,
      'travelOption': travelOption.toMap(),
      'travelDate': travelDate.toIso8601String(),
      'numberOfPersons': numberOfPersons,
      'totalAmount': totalAmount,
      'status': status.name,
      'bookingDate': bookingDate.toIso8601String(),
      'bookingReference': bookingReference,
    };
  }
}

enum BookingStatus {
  pending,
  confirmed,
  cancelled,
  completed,
}