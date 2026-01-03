import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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

  String get formattedTimeSlot {
    return timeSlot;
  }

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
}