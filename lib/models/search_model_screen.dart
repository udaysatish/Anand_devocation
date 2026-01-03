import 'package:anand_dev/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../app/theme/theme_provider.dart';

class SearchModalScreen extends StatefulWidget {
  const SearchModalScreen({Key? key}) : super(key: key);

  @override
  State<SearchModalScreen> createState() => _SearchModalScreenState();
}

class _SearchModalScreenState extends State<SearchModalScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  DateTime? _departureDate;
  DateTime? _returnDate;
  int _adults = 1;
  int _children = 0;
  int _rooms = 1;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final primaryColor = themeProvider.primaryColor;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () =>context.pop(context),
        ),
        title: const Text('Search Pilgrimage'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // From-To Section
            _buildFromToSection(primaryColor, context),

            // Dates Section
            _buildDatesSection(primaryColor, context),

            // Travelers & Rooms
            _buildTravelersSection(primaryColor, context),

            // Search Button
            const SizedBox(height: 30),
            _buildSearchButton(primaryColor, context),
          ],
        ),
      ),
    );
  }

  Widget _buildFromToSection(Color primaryColor, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // From Field
          _buildLocationField(
            controller: _fromController,
            label: 'From',
            hintText: 'Enter city or temple',
            prefixIcon: Icons.location_on_outlined,
            primaryColor: primaryColor,
          ),

          const SizedBox(height: 16),

          // To Field
          _buildLocationField(
            controller: _toController,
            label: 'To',
            hintText: 'Enter destination temple',
            prefixIcon: Icons.location_city_outlined,
            primaryColor: primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required IconData prefixIcon,
    required Color primaryColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(prefixIcon, color: primaryColor, size: 20),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: hintText,
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.grey[500]),
                  ),
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              if (controller.text.isNotEmpty)
                IconButton(
                  icon: Icon(Icons.close, color: Colors.grey[500], size: 18),
                  onPressed: () => controller.clear(),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDatesSection(Color primaryColor, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Departure Date
          _buildDateField(
            label: 'Departure Date',
            date: _departureDate,
            onTap: () => _selectDate(context, isDeparture: true),
            primaryColor: primaryColor,
          ),

          const SizedBox(height: 16),

          // Return Date
          _buildDateField(
            label: 'Return Date',
            date: _returnDate,
            onTap: () => _selectDate(context, isDeparture: false),
            primaryColor: primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
    required Color primaryColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: primaryColor,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    date != null ? _formatDate(date) : 'Select Date',
                    style: TextStyle(
                      color: date != null ? Colors.black : Colors.grey[500],
                      fontSize: 16,
                    ),
                  ),
                ),
                if (date != null)
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.grey[500], size: 18),
                    onPressed: () {
                      setState(() {
                        if (label.contains('Departure')) {
                          _departureDate = null;
                        } else {
                          _returnDate = null;
                        }
                      });
                    },
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTravelersSection(Color primaryColor, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Travelers
          _buildCounterRow(
            label: 'Travelers',
            count: _adults + _children,
            onTap: () => _showTravelerModal(context),
            primaryColor: primaryColor,
          ),

          const SizedBox(height: 16),

          // Rooms
          _buildCounterRow(
            label: 'Rooms',
            count: _rooms,
            onTap: () => _showRoomsModal(context),
            primaryColor: primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildCounterRow({
    required String label,
    required int count,
    required VoidCallback onTap,
    required Color primaryColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  label == 'Travelers'
                      ? Icons.people_outline
                      : Icons.hotel_outlined,
                  color: primaryColor,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label == 'Travelers'
                        ? '$count ${count == 1 ? 'Traveler' : 'Travelers'}'
                        : '$count ${count == 1 ? 'Room' : 'Rooms'}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[500],
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchButton(Color primaryColor, BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle search
          _performSearch();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 20),
            SizedBox(width: 10),
            Text(
              'Search Pilgrimage',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context,
      {required bool isDeparture}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isDeparture) {
          _departureDate = picked;
        } else {
          _returnDate = picked;
        }
      });
    }
  }

  void _showTravelerModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Select Travelers',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Adults
                  _buildCounterItem(
                    label: 'Adults',
                    description: '12+ years',
                    count: _adults,
                    onIncrement: () {
                      setState(() {
                        _adults++;
                      });
                    },
                    onDecrement: () {
                      if (_adults > 1) {
                        setState(() {
                          _adults--;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  // Children
                  _buildCounterItem(
                    label: 'Children',
                    description: '2-12 years',
                    count: _children,
                    onIncrement: () {
                      setState(() {
                        _children++;
                      });
                    },
                    onDecrement: () {
                      if (_children > 0) {
                        setState(() {
                          _children--;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        // Update main state
                        _adults = _adults;
                        _children = _children;
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Apply', style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCounterItem({
    required String label,
    required String description,
    required int count,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              description,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              onPressed: onDecrement,
              style: IconButton.styleFrom(
                backgroundColor: Colors.grey[200],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: Icon(Icons.remove,
                  color: count > (label == 'Adults' ? 1 : 0)
                      ? Colors.black
                      : Colors.grey),
            ),
            const SizedBox(width: 16),
            Text(
              '$count',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 16),
            IconButton(
              onPressed: onIncrement,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.primaryColor.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: Icon(Icons.add, color: AppColors.primaryColor),
            ),
          ],
        ),
      ],
    );
  }

  void _showRoomsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Select Rooms',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildCounterItem(
                    label: 'Rooms',
                    description: 'Number of rooms needed',
                    count: _rooms,
                    onIncrement: () {
                      setState(() {
                        _rooms++;
                      });
                    },
                    onDecrement: () {
                      if (_rooms > 1) {
                        setState(() {
                          _rooms--;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        // Update main state
                        _rooms = _rooms;
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Apply', style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day} ${_getMonthName(date.month)} ${date.year}';
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  void _performSearch() {
    // Implement your search logic here
    print('Searching for pilgrimage...');
    print('From: ${_fromController.text}');
    print('To: ${_toController.text}');
    print('Departure: $_departureDate');
    print('Return: $_returnDate');
    print('Travelers: ${_adults + _children}');
    print('Rooms: $_rooms');

    // Navigate to search results or close modal
    Navigator.pop(context);
    // You can navigate to search results screen here
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }
}
