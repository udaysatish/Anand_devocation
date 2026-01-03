// screens/festival_book_now_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../app/theme/app_colors.dart';
import '../app/theme/theme_provider.dart';
import '../providers/festival_provider.dart';


class FestivalBookNowScreen extends StatefulWidget {
  final String festivalId;

  const FestivalBookNowScreen({super.key, required this.festivalId});

  @override
  State<FestivalBookNowScreen> createState() => _FestivalBookNowScreenState();
}

class _FestivalBookNowScreenState extends State<FestivalBookNowScreen> {
  DateTime? _selectedDate;
  int _numberOfPersons = 2;
  final List<String> _availableServices = [
    'Special Darshan Pass',
    'Prasad Booking',
    'Priest Services',
    'Parking Pass',
    'Accommodation',
    'Transportation',
  ];

  @override
  void initState() {
    super.initState();
    _initializeBooking();
  }

  void _initializeBooking() {
    final festivalProvider = Provider.of<FestivalProvider>(context, listen: false);
    final festival = festivalProvider.getFestivalById(widget.festivalId);

    // Parse date from festival string (e.g., "March 8, 2026")
    DateTime selectedDate;
    try {
      selectedDate = DateFormat('MMMM d, yyyy').parse(festival.date);
    } catch (e) {
      selectedDate = DateTime.now().add(const Duration(days: 30));
    }

    setState(() {
      _selectedDate = selectedDate;
    });

    festivalProvider.createNewBooking(
      festivalId: festival.id,
      festivalName: festival.name,
      selectedDate: selectedDate,
      numberOfPersons: _numberOfPersons,
      selectedServices: [],
    );
  }

  void _selectDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });

      final festivalProvider = Provider.of<FestivalProvider>(context, listen: false);
      festivalProvider.updateSelectedDate(pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final festivalProvider = Provider.of<FestivalProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    final festival = festivalProvider.getFestivalById(widget.festivalId);
    final booking = festivalProvider.currentBooking;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Festival Experience'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            festivalProvider.clearCurrentBooking();
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Festival Summary
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: NetworkImage(festival.image),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                festival.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                festival.date,
                                style: TextStyle(
                                  color: onSurfaceColor.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Divider(color: onSurfaceColor.withOpacity(0.1)),
                    const SizedBox(height: 8),
                    Text(
                      festival.location,
                      style: TextStyle(
                        color: onSurfaceColor.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Date Selection
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Date',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Choose your preferred date for festival celebration',
                      style: TextStyle(
                        color: onSurfaceColor.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: () => _selectDate(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: onSurfaceColor.withOpacity(0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              color: primaryColor,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _selectedDate == null
                                    ? 'Select Celebration Date'
                                    : DateFormat('EEEE, MMMM d, yyyy').format(_selectedDate!),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: _selectedDate == null
                                      ? onSurfaceColor.withOpacity(0.5)
                                      : onSurfaceColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Number of Persons
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Number of Participants',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'How many people will be attending?',
                      style: TextStyle(
                        color: onSurfaceColor.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        IconButton(
                          onPressed: _numberOfPersons > 1
                              ? () {
                                  setState(() => _numberOfPersons--);
                                  festivalProvider.updateNumberOfPersons(_numberOfPersons);
                                }
                              : null,
                          style: IconButton.styleFrom(
                            backgroundColor: _numberOfPersons > 1
                                ? primaryColor
                                : onSurfaceColor.withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: Icon(
                            Icons.remove,
                            color: _numberOfPersons > 1 ? Colors.white : onSurfaceColor.withOpacity(0.5),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          width: 80,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: onSurfaceColor.withOpacity(0.2)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _numberOfPersons.toString(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        IconButton(
                          onPressed: _numberOfPersons < 10
                              ? () {
                                  setState(() => _numberOfPersons++);
                                  festivalProvider.updateNumberOfPersons(_numberOfPersons);
                                }
                              : null,
                          style: IconButton.styleFrom(
                            backgroundColor: _numberOfPersons < 10
                                ? primaryColor
                                : onSurfaceColor.withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: Icon(
                            Icons.add,
                            color: _numberOfPersons < 10
                                ? Colors.white
                                : onSurfaceColor.withOpacity(0.5),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Max: 10 persons',
                          style: TextStyle(
                            color: onSurfaceColor.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Additional Services
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Additional Services',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enhance your festival experience with these services',
                      style: TextStyle(
                        color: onSurfaceColor.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._availableServices.map((service) {
                      final isSelected = booking?.selectedServices.contains(service) ?? false;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          elevation: 0,
                          color: isSelected
                              ? primaryColor.withOpacity(0.1)
                              : surfaceColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: isSelected
                                  ? primaryColor
                                  : onSurfaceColor.withOpacity(0.1),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: isSelected,
                              onChanged: (value) {
                                festivalProvider.toggleService(service);
                              },
                              activeColor: primaryColor,
                            ),
                            title: Text(
                              service,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: isSelected ? primaryColor : onSurfaceColor,
                              ),
                            ),
                            trailing: Text(
                              '+ ₹500',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isSelected ? primaryColor : onSurfaceColor,
                              ),
                            ),
                            onTap: () {
                              festivalProvider.toggleService(service);
                            },
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Price Summary
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cost Breakdown',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildPriceRow('Base Contribution', 500.0),
                    _buildPriceRow('Participants (×$_numberOfPersons)', 500.0 * _numberOfPersons),
                    if (booking != null && booking.selectedServices.isNotEmpty)
                      _buildPriceRow(
                        'Additional Services (${booking.selectedServices.length})',
                        booking.selectedServices.length * 500.0,
                      ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Contribution',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          booking != null
                              ? '₹${(500.0 * _numberOfPersons + (booking.selectedServices.length * 500)).toStringAsFixed(0)}'
                              : '₹0',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Note
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.blue.withOpacity(0.1),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: Colors.blue,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'All contributions are used for temple maintenance, charity, and festival arrangements. You will receive a receipt for your donation.',
                      style: TextStyle(
                        color: Colors.blue.shade800,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Contribution',
                    style: TextStyle(
                      fontSize: 12,
                      color: onSurfaceColor.withOpacity(0.6),
                    ),
                  ),
                  Text(
                    booking != null
                        ? '₹${(500.0 * _numberOfPersons + (booking.selectedServices.length * 500)).toStringAsFixed(0)}'
                        : '₹0',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => FestivalBookingConfirmationDialog(
                      festival: festival,
                      booking: booking!,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.celebration_rounded, size: 20),
                label: const Text(
                  'Confirm Booking',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: AppColors.errorColor.withOpacity(0.7)),
          ),
          Text(
            '₹${amount.toStringAsFixed(0)}',
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// Booking Confirmation Dialog
class FestivalBookingConfirmationDialog extends StatelessWidget {
  final Festival festival;
  final FestivalBooking booking;

  const FestivalBookingConfirmationDialog({
    super.key,
    required this.festival,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    final festivalProvider = Provider.of<FestivalProvider>(context, listen: false);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final primaryColor = themeProvider.primaryColor;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.celebration_rounded,
                size: 48,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Confirm Festival Booking',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Please review your festival celebration details',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Festival'),
                      Text(
                        festival.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Date'),
                      Text(
                        DateFormat('dd MMM yyyy').format(booking.selectedDate),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Participants'),
                      Text(
                        booking.numberOfPersons.toString(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  if (booking.selectedServices.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Services'),
                        Text(
                          '${booking.selectedServices.length} selected',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Contribution'),
                      Text(
                        '₹${(500.0 * booking.numberOfPersons + (booking.selectedServices.length * 500)).toStringAsFixed(0)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      festivalProvider.confirmBooking();
                      Navigator.pop(context); // Close dialog
                      Navigator.pop(context); // Go back to detail screen
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Festival booking confirmed successfully!'),
                          backgroundColor: Colors.green,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Confirm & Pay'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}