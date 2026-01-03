class Temple {
  final String id;
  final String name;
  final String description;
  final String state;
  final String city;
  final String location;
  final String deity;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final double startingPrice;
  final List<DarshanOption> darshanOptions;
  final List<String> facilities;
  final List<String> festivals;
  final String history;
  final String bestTimeToVisit;
  final double latitude;
  final double longitude;

  Temple({
    required this.id,
    required this.name,
    required this.description,
    required this.state,
    required this.city,
    required this.location,
    required this.deity,
    required this.images,
    required this.rating,
    required this.reviewCount,
    required this.startingPrice,
    required this.darshanOptions,
    required this.facilities,
    required this.festivals,
    required this.history,
    required this.bestTimeToVisit,
    required this.latitude,
    required this.longitude,
  });

  factory Temple.fromJson(Map<String, dynamic> json) {
    return Temple(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      state: json['state'],
      city: json['city'],
      location: json['location'],
      deity: json['deity'],
      images: List<String>.from(json['images']),
      rating: json['rating'].toDouble(),
      reviewCount: json['reviewCount'],
      startingPrice: json['startingPrice'].toDouble(),
      darshanOptions: List<DarshanOption>.from(
        json['darshanOptions'].map((x) => DarshanOption.fromJson(x)),
      ),
      facilities: List<String>.from(json['facilities']),
      festivals: List<String>.from(json['festivals']),
      history: json['history'],
      bestTimeToVisit: json['bestTimeToVisit'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
    );
  }
}

class DarshanOption {
  final String id;
  final String type;
  final String description;
  final double price;
  final String duration;
  final List<String> inclusions;
  final bool isAvailable;

  DarshanOption({
    required this.id,
    required this.type,
    required this.description,
    required this.price,
    required this.duration,
    required this.inclusions,
    required this.isAvailable,
  });

  factory DarshanOption.fromJson(Map<String, dynamic> json) {
    return DarshanOption(
      id: json['id'],
      type: json['type'],
      description: json['description'],
      price: json['price'].toDouble(),
      duration: json['duration'],
      inclusions: List<String>.from(json['inclusions']),
      isAvailable: json['isAvailable'],
    );
  }
}

class BookingSlot {
  final String id;
  final DateTime date;
  final String timeSlot;
  final int availableSeats;
  final bool isAvailable;

  BookingSlot({
    required this.id,
    required this.date,
    required this.timeSlot,
    required this.availableSeats,
    required this.isAvailable,
  });
}