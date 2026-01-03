// screens/pilgrimage_book_now_screen.dart
import 'package:anand_dev/app/theme/app_colors.dart';
import 'package:anand_dev/app/theme/theme_provider.dart';
import 'package:anand_dev/providers/pilgrimage_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class PilgrimageBookNowScreen extends StatefulWidget {
  final String packageId;

  const PilgrimageBookNowScreen({super.key, required this.packageId});

  @override
  State<PilgrimageBookNowScreen> createState() =>
      _PilgrimageBookNowScreenState();
}

class _PilgrimageBookNowScreenState extends State<PilgrimageBookNowScreen> {
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;
  int _numberOfPersons = 2;
  

  final List<String> _availableAddons = [
    'Travel Insurance',
    'VIP Darshan',
    'Accommodation Upgrade',
    'Meal Plan',
    'Local Guide',
  ];

  @override
  void initState() {
    super.initState();
    _initializeBooking();
  }

  void _initializeBooking() {
    final pilgrimageProvider =
        Provider.of<PilgrimageProvider>(context, listen: false);
    final package = pilgrimageProvider.getPackageById(widget.packageId);

    final startDate = DateTime.now().add(const Duration(days: 7));
    final endDate = startDate.add(Duration(days: package.days));

    pilgrimageProvider.createNewBooking(
      packageId: package.id,
      packageName: package.title,
      basePrice: package.startingPrice.toDouble(),
      numberOfPersons: _numberOfPersons,
      startDate: startDate,
      endDate: endDate,
      selectedAddons: [],
    );

    setState(() {
      _selectedStartDate = startDate;
      _selectedEndDate = endDate;
    });
  }

  void _selectStartDate(BuildContext context) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate:
          _selectedStartDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now().add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate != null) {
      final pilgrimageProvider =
          Provider.of<PilgrimageProvider>(context, listen: false);
      final package = pilgrimageProvider.getPackageById(widget.packageId);
      final endDate = selectedDate.add(Duration(days: package.days));

      setState(() {
        _selectedStartDate = selectedDate;
        _selectedEndDate = endDate;
      });

      pilgrimageProvider.updateDates(selectedDate, endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pilgrimageProvider = Provider.of<PilgrimageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    final package = pilgrimageProvider.getPackageById(widget.packageId);
    final booking = pilgrimageProvider.currentBooking;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Package'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            pilgrimageProvider.clearCurrentBooking();
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Package Summary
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
                              image: NetworkImage(package.image),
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
                                package.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${package.days} Days • ${package.category}',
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Base Price'),
                        Text(
                          '₹${package.startingPrice}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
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
                      'Select Dates',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Start Date',
                                style: TextStyle(
                                  color: onSurfaceColor.withOpacity(0.6),
                                ),
                              ),
                              const SizedBox(height: 8),
                              InkWell(
                                onTap: () => _selectStartDate(context),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: onSurfaceColor.withOpacity(0.2),
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today_rounded,
                                        color: primaryColor,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        _selectedStartDate == null
                                            ? 'Select Start Date'
                                            : DateFormat('dd MMM yyyy')
                                                .format(_selectedStartDate!),
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'End Date',
                                style: TextStyle(
                                  color: onSurfaceColor.withOpacity(0.6),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: onSurfaceColor.withOpacity(0.2),
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  color: onSurfaceColor.withOpacity(0.05),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_today_rounded,
                                      color: onSurfaceColor.withOpacity(0.5),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      _selectedEndDate == null
                                          ? 'Auto-calculated'
                                          : DateFormat('dd MMM yyyy')
                                              .format(_selectedEndDate!),
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: _selectedEndDate == null
                                            ? onSurfaceColor.withOpacity(0.5)
                                            : onSurfaceColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (_selectedEndDate != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          'Total Duration: ${package.days} days',
                          style: TextStyle(
                            color: onSurfaceColor.withOpacity(0.6),
                            fontStyle: FontStyle.italic,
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
                      'Number of Persons',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        IconButton(
                          onPressed: _numberOfPersons > 1
                              ? () {
                                  setState(() => _numberOfPersons--);
                                  pilgrimageProvider
                                      .updateNumberOfPersons(_numberOfPersons);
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
                            color: _numberOfPersons > 1
                                ? Colors.white
                                : onSurfaceColor.withOpacity(0.5),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          width: 80,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: onSurfaceColor.withOpacity(0.2)),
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
                          onPressed: _numberOfPersons < package.maxPersons
                              ? () {
                                  setState(() => _numberOfPersons++);
                                  pilgrimageProvider
                                      .updateNumberOfPersons(_numberOfPersons);
                                }
                              : null,
                          style: IconButton.styleFrom(
                            backgroundColor:
                                _numberOfPersons < package.maxPersons
                                    ? primaryColor
                                    : onSurfaceColor.withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: Icon(
                            Icons.add,
                            color: _numberOfPersons < package.maxPersons
                                ? Colors.white
                                : onSurfaceColor.withOpacity(0.5),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Max: ${package.maxPersons}',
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

            // Add-ons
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
                      'Add-on Services',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enhance your experience with these services',
                      style: TextStyle(
                        color: onSurfaceColor.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._availableAddons.map((addon) {
                      final isSelected =
                          booking?.selectedAddons.contains(addon) ?? false;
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
                                pilgrimageProvider.toggleAddon(addon);
                              },
                              activeColor: primaryColor,
                            ),
                            title: Text(
                              addon,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color:
                                    isSelected ? primaryColor : onSurfaceColor,
                              ),
                            ),
                            trailing: Text(
                              '+ ₹500',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color:
                                    isSelected ? primaryColor : onSurfaceColor,
                              ),
                            ),
                            onTap: () {
                              pilgrimageProvider.toggleAddon(addon);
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
                      'Price Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildPriceRow(
                        'Base Price', package.startingPrice.toDouble()),
                    _buildPriceRow('Persons (×$_numberOfPersons)',
                        package.startingPrice * _numberOfPersons.toDouble()),
                    if (booking != null && booking.selectedAddons.isNotEmpty)
                      _buildPriceRow(
                        'Add-ons (${booking.selectedAddons.length})',
                        booking.selectedAddons.length * 500.0,
                      ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Amount',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          booking != null
                              ? '₹${(booking.totalPrice + (booking.selectedAddons.length * 500)).toStringAsFixed(0)}'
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

            // Terms and Conditions
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: onSurfaceColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Terms & Conditions',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• 50% advance payment required for booking\n'
                    '• Cancellation allowed up to 7 days before start date\n'
                    '• Dates can be rescheduled based on availability\n'
                    '• All prices include taxes and service charges',
                    style: TextStyle(
                      fontSize: 12,
                      color: onSurfaceColor.withOpacity(0.7),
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
                    'Total Amount',
                    style: TextStyle(
                      fontSize: 12,
                      color: onSurfaceColor.withOpacity(0.6),
                    ),
                  ),
                  Text(
                    booking != null
                        ? '₹${(booking.totalPrice + (booking.selectedAddons.length * 500)).toStringAsFixed(0)}'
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
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to confirmation screen
                  showDialog(
                    context: context,
                    builder: (context) => BookingConfirmationDialog(
                      package: package,
                      booking: booking!,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_rounded, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Proceed to Pay',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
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
            style: TextStyle(
                color: AppColors.lightOnSurfaceVariant.withOpacity(0.7)),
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
class BookingConfirmationDialog extends StatelessWidget {
  final PilgrimagePackage package;
  final PilgrimageBooking booking;

  const BookingConfirmationDialog({
    super.key,
    required this.package,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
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
                Icons.verified_rounded,
                size: 48,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Confirm Booking',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Please confirm your booking details',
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
                      const Text('Package'),
                      Text(
                        package.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Dates'),
                      Text(
                        '${DateFormat('dd MMM').format(booking.startDate)} - ${DateFormat('dd MMM yyyy').format(booking.endDate)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Persons'),
                      Text(
                        booking.numberOfPersons.toString(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Amount'),
                      Text(
                        '₹${(booking.totalPrice + (booking.selectedAddons.length * 500)).toStringAsFixed(0)}',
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
                      final pilgrimageProvider =
                          Provider.of<PilgrimageProvider>(context,
                              listen: false);
                      pilgrimageProvider.confirmBooking();
                      Navigator.pop(context); // Close dialog
                      Navigator.pop(context); // Go back to detail screen
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              const Text('Booking confirmed successfully!'),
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
                    child: const Text('Confirm'),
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
