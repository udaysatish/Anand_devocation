import 'package:intl/intl.dart';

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

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'age': age,
      'idProofType': idProofType,
      'idProofNumber': idProofNumber,
    };
  }
}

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

class BookingModel {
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

  BookingModel({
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
  });

  // Factory constructor for creating a Booking from JSON
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String? ?? '',
      templeId: json['templeId'] as String? ?? '',
      darshanOptionId: json['darshanOptionId'] as String? ?? '',
      templeName: json['templeName'] as String? ?? '',
      date: json['date'] != null
          ? DateTime.parse(json['date'] as String)
          : DateTime.now(),
      timeSlot: json['timeSlot'] as String? ?? '',
      darshanType: json['darshanType'] as String? ?? '',
      numberOfPersons: json['numberOfPersons'] as int? ?? 1,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'Confirmed',
      bookingDate: json['bookingDate'] != null
          ? DateTime.parse(json['bookingDate'] as String)
          : DateTime.now(),
    );
  }
}
