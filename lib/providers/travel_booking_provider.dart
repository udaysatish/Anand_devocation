// // providers/booking_provider.dart
// import 'package:anand_dev/providers/booking_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:anand_dev/models/booking_model.dart';
// import 'package:anand_dev/models/temple_model.dart';

// class TravelBookingProvider extends ChangeNotifier {
//   // List of bookings
//   final List<Booking> _bookings = [];

//   // List of trip items (wishlist)
//   final List<TripItem> _tripList = [];

//   // Get bookings list
//   List<Booking> get bookings => _bookings;

//   // Get trip list
//   List<TripItem> get tripList => _tripList;

//   // Add a new booking
//   void addBooking({
//     required String templeId,
//     required String darshanOptionId,
//     required DateTime date,
//     required int numberOfPersons,
//     required String templeName,
//     required String darshanType,
//     required double amount,
//   }) {
//     // Generate a unique ID for the booking
//     final bookingId = DateTime.now().millisecondsSinceEpoch.toString();
    
//     // Generate booking reference
//     final bookingReference = 'BK${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

//     // Create new booking
//     final newBooking = Booking(
//       id: bookingId,
//       templeId: templeId,
//       templeName: templeName,
//       darshanOptionId: darshanOptionId,
//       darshanType: darshanType,
//       date: date,
//       numberOfPersons: numberOfPersons,
//       amount: amount,
//       bookingDate: DateTime.now(),
//       bookingReference: bookingReference,
//       status: 'confirmed',
//     );

//     // Add to bookings list
//     _bookings.add(newBooking);
    
//     // Notify listeners
//     notifyListeners();
    
//     // Print for debugging
//     print('Booking added: ${newBooking.toMap()}');
//   }

//   // Get bookings by temple ID
//   List<Booking> getBookingsByTemple(String templeId) {
//     return _bookings
//         .where((booking) => booking.templeId == templeId)
//         .toList();
//   }

//   // Get booking by ID
//   Booking? getBookingById(String bookingId) {
//     try {
//       return _bookings.firstWhere((booking) => booking.id == bookingId);
//     } catch (e) {
//       return null;
//     }
//   }

//   // Cancel a booking
//   void cancelBooking(String bookingId) {
//     final index = _bookings.indexWhere((booking) => booking.id == bookingId);
//     if (index != -1) {
//       _bookings[index] = _bookings[index].copyWith(status: 'cancelled');
//       notifyListeners();
//     }
//   }

//   // Add temple to trip list
//   void addToTrip(Temple temple) {
//     // Check if already in trip list
//     if (!_tripList.any((item) => item.id == temple.id)) {
//       final tripItem = TripItem.fromTemple(temple);
//       _tripList.add(tripItem);
//       notifyListeners();
//       print('Added to trip: ${temple.name}');
//     }
//   }

//   // Remove from trip list
//   void removeFromTrip(String templeId) {
//     _tripList.removeWhere((item) => item.id == templeId);
//     notifyListeners();
//     print('Removed from trip: $templeId');
//   }

//   // Check if temple is in trip list
//   bool isInTrip(String templeId) {
//     return _tripList.any((item) => item.id == templeId);
//   }

//   // Clear all bookings (for testing)
//   void clearAllBookings() {
//     _bookings.clear();
//     notifyListeners();
//   }
// }

// // Extension to copy a Booking with new values
// extension BookingCopyWith on Booking {
//   Booking copyWith({
//     String? id,
//     String? templeId,
//     String? templeName,
//     String? darshanOptionId,
//     String? darshanType,
//     DateTime? date,
//     int? numberOfPersons,
//     double? amount,
//     DateTime? bookingDate,
//     String? status,
//     String? bookingReference,
//   }) {
//     return Booking(
//       id: id ?? this.id,
//       templeId: templeId ?? this.templeId,
//       templeName: templeName ?? this.templeName,
//       darshanOptionId: darshanOptionId ?? this.darshanOptionId,
//       darshanType: darshanType ?? this.darshanType,
//       date: date ?? this.date,
//       numberOfPersons: numberOfPersons ?? this.numberOfPersons,
//       amount: amount ?? this.amount,
//       bookingDate: bookingDate ?? this.bookingDate,
//       status: status ?? this.status,
//       bookingReference: bookingReference ?? this.bookingReference,
//     );
//   }
// }