// models/booking_model.dart
import 'package:anand_dev/providers/bookings/booknow_provider.dart';
import 'package:intl/intl.dart';

class Booking {
  final String id;
  final String templeId;
  final String templeName;
  final String darshanOptionId;
  final String darshanType;
  final double amount;
  final DateTime date;
  final int numberOfPersons;
  final DateTime createdAt;
  final BookingStatus status;
  final String bookingReference;
  final DateTime? confirmedAt;

  Booking({
    required this.id,
    required this.templeId,
    required this.templeName,
    required this.darshanOptionId,
    required this.darshanType,
    required this.amount,
    required this.date,
    required this.numberOfPersons,
    required this.createdAt,
    required this.status,
    required this.bookingReference,
    this.confirmedAt,
  });

  String get formattedDate => DateFormat('dd MMM yyyy').format(date);
  String get formattedTime => DateFormat('hh:mm a').format(date);
  String get formattedAmount => '₹${amount.toStringAsFixed(2)}';

  Booking copyWith({
    String? id,
    String? templeId,
    String? templeName,
    String? darshanOptionId,
    String? darshanType,
    double? amount,
    DateTime? date,
    int? numberOfPersons,
    DateTime? createdAt,
    BookingStatus? status,
    String? bookingReference,
    DateTime? confirmedAt,
  }) {
    return Booking(
      id: id ?? this.id,
      templeId: templeId ?? this.templeId,
      templeName: templeName ?? this.templeName,
      darshanOptionId: darshanOptionId ?? this.darshanOptionId,
      darshanType: darshanType ?? this.darshanType,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      numberOfPersons: numberOfPersons ?? this.numberOfPersons,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      bookingReference: bookingReference ?? this.bookingReference,
      confirmedAt: confirmedAt ?? this.confirmedAt,
    );
  }
}