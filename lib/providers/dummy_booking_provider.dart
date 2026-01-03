import 'package:flutter/foundation.dart';
import '../models/booking_model.dart';

class DummyBookingProvider with ChangeNotifier {
  BookingSlot? _selectedSlot;
  List<DevoteeInfo> _devotees = [];
  List<AddOnItem> _availableAddOns = [];
  double _baseFare = 500.0; // Example base fare

  BookingSlot? get selectedSlot => _selectedSlot;
  List<DevoteeInfo> get devotees => _devotees;
  List<AddOnItem> get availableAddOns => _availableAddOns;
  double get baseFare => _baseFare;

  BookingProvider() {
    _initializeAddOns();
  }

  void _initializeAddOns() {
    _availableAddOns = [
      AddOnItem(
        type: AddOnType.accommodation,
        title: 'Deluxe Accommodation',
        description: '2 nights stay in temple guest house',
        price: 2500.0,
      ),
      AddOnItem(
        type: AddOnType.accommodation,
        title: 'Premium Accommodation',
        description: '2 nights in premium guest house with meals',
        price: 4500.0,
      ),
      AddOnItem(
        type: AddOnType.travel,
        title: 'Local Transport',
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

  // Generate slots for next 30 days
  List<BookingSlot> getAvailableSlots() {
    final now = DateTime.now();
    final slots = <BookingSlot>[];

    for (int i = 0; i < 30; i++) {
      final date = now.add(Duration(days: i));

      // Morning slots
      slots.add(BookingSlot(
        id: '${date.millisecondsSinceEpoch}_morning',
        date: date,
        timeSlot: '06:00 AM - 09:00 AM',
        capacity: 200,
        booked: date.weekday == 6 || date.weekday == 7
            ? 180
            : 120, // More booked on weekends
        isAvailable: true,
      ));

      // Afternoon slots
      slots.add(BookingSlot(
        id: '${date.millisecondsSinceEpoch}_afternoon',
        date: date,
        timeSlot: '11:00 AM - 02:00 PM',
        capacity: 150,
        booked: date.weekday == 6 || date.weekday == 7 ? 140 : 90,
        isAvailable: true,
      ));

      // Evening slots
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

  void addDevotee(DevoteeInfo devotee) {
    _devotees.add(devotee);
    notifyListeners();
  }

  void updateDevotee(int index, DevoteeInfo devotee) {
    if (index >= 0 && index < _devotees.length) {
      _devotees[index] = devotee;
      notifyListeners();
    }
  }

  void removeDevotee(int index) {
    if (index >= 0 && index < _devotees.length) {
      _devotees.removeAt(index);
      notifyListeners();
    }
  }

  void toggleAddOn(int index) {
    if (index >= 0 && index < _availableAddOns.length) {
      _availableAddOns[index].isSelected = !_availableAddOns[index].isSelected;
      notifyListeners();
    }
  }

  List<AddOnItem> get selectedAddOns {
    return _availableAddOns.where((addOn) => addOn.isSelected).toList();
  }

  BookingSummary get bookingSummary {
    return BookingSummary(
      baseFare: _baseFare * _devotees.length,
      selectedAddOns: selectedAddOns,
    );
  }

  void clearBooking() {
    _selectedSlot = null;
    _devotees.clear();
    for (var addOn in _availableAddOns) {
      addOn.isSelected = false;
    }
    notifyListeners();
  }

  Future<bool> confirmBooking() async {
    // Here you would typically send booking to your backend
    await Future.delayed(const Duration(seconds: 2)); // Simulate API call

    // Clear booking after successful confirmation
    clearBooking();
    return true;
  }
}
