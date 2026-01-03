// providers/booking_provider.dart
import 'package:anand_dev/providers/bookings/booking_model.dart';
import 'package:flutter/material.dart';
import 'package:anand_dev/models/booking_model.dart';

class BookingNowProvider extends ChangeNotifier {
  List<Booking> _bookings = [];
  Booking? _currentBooking;

  List<Booking> get bookings => _bookings;
  Booking? get currentBooking => _currentBooking;

  void createNewBooking({
    required String templeId,
    required String templeName,
    required String darshanOptionId,
    required String darshanType,
    required double amount,
    required DateTime date,
    required int numberOfPersons,
  }) {
    _currentBooking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      templeId: templeId,
      templeName: templeName,
      darshanOptionId: darshanOptionId,
      darshanType: darshanType,
      amount: amount,
      date: date,
      numberOfPersons: numberOfPersons,
      createdAt: DateTime.now(),
      status: BookingStatus.pending,
      bookingReference: 'ANAND-${DateTime.now().millisecondsSinceEpoch}',
    );
    notifyListeners();
  }

  void updateNumberOfPersons(int persons) {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(
        numberOfPersons: persons,
        amount: _currentBooking!.amount * (persons / _currentBooking!.numberOfPersons),
      );
      notifyListeners();
    }
  }

  void updateDate(DateTime date) {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(date: date);
      notifyListeners();
    }
  }

  void confirmBooking() {
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(
        status: BookingStatus.confirmed,
        confirmedAt: DateTime.now(),
      );
      _bookings.add(_currentBooking!);
      notifyListeners();
    }
  }

  void cancelBooking() {
    _currentBooking = null;
    notifyListeners();
  }

  void clearCurrentBooking() {
    _currentBooking = null;
    notifyListeners();
  }
}

enum BookingStatus {
  pending,
  confirmed,
  cancelled,
  completed,
}