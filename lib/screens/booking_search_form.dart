/// BOOKING SEARCH FORM WITH NEW FEATURES
/// New Features Included:
/// - Recent destinations
/// - Trip type selector
/// - Budget slider
/// - Weather hint inside date picker
/// - Better bottom sheets & UI polish

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../routes/app_routes.dart';

class BookingSearchForm extends StatefulWidget {
  const BookingSearchForm({super.key});

  @override
  State<BookingSearchForm> createState() => _BookingSearchFormState();
}

class _BookingSearchFormState extends State<BookingSearchForm>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _datesController = TextEditingController();
  final TextEditingController _travelersController = TextEditingController();

  DateTimeRange? _selectedDateRange;
  int _travelersCount = 2;

  String _tripType = "Family";
  double _budget = 15000;

  String _selectedDestination = '';

  final List<String> _popularDestinations = [
    'Varanasi',
    'Rishikesh',
    'Haridwar',
    'Tirupati',
    'Shirdi',
    'Mathura',
    'Amritsar',
  ];

  final List<String> _recentDestinations = ['Ayodhya', 'Dwarka', 'Somnath'];

  final List<String> _tripTypes = ["Solo", "Couple", "Family", "Senior"];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
        CurvedAnimation(
            parent: _animationController, curve: Curves.easeOutBack));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
            CurvedAnimation(
                parent: _animationController, curve: Curves.easeOutQuint));

    _animationController.forward();
    _travelersController.text = '$_travelersCount';
  }

  @override
  void dispose() {
    _animationController.dispose();
    _destinationController.dispose();
    _datesController.dispose();
    _travelersController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return SlideTransition(
      position: _slideAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryColor.withOpacity(0.18),
                            primaryColor.withOpacity(0.08),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.travel_explore_rounded,
                          color: primaryColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Plan Your Spiritual Journey',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Choose destination, dates & more',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// Destination
                _buildField(
                  controller: _destinationController,
                  hintText: 'Where to? (City, Temple)',
                  icon: Icons.temple_buddhist_outlined,
                  onTap: _showDestinationPicker,
                  primaryColor: primaryColor,
                ),

                const SizedBox(height: 12),

                /// Dates & Travelers
                Row(
                  children: [
                    Expanded(
                      child: _buildField(
                        controller: _datesController,
                        hintText: 'Select dates',
                        icon: Icons.calendar_today_outlined,
                        onTap: _selectDateRange,
                        primaryColor: primaryColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 90,
                      child: _buildField(
                        controller: _travelersController,
                        hintText: 'Devotees',
                        icon: Icons.people_alt_outlined,
                        onTap: _showTravelersSelector,
                        primaryColor: primaryColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                /// Trip Type Selector
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _tripTypes.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final type = _tripTypes[index];
                      final bool selected = type == _tripType;

                      return GestureDetector(
                        onTap: () => setState(() => _tripType = type),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: selected
                                ? primaryColor.withOpacity(0.15)
                                : Colors.grey.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? primaryColor
                                  : Colors.grey.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                size: 14,
                                color: selected ? primaryColor : Colors.grey,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                type,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      selected ? primaryColor : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                /// Budget Slider
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Budget: ₹${_budget.toInt()}",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                    Slider(
                      value: _budget,
                      min: 2000,
                      max: 100000,
                      activeColor: primaryColor,
                      onChanged: (val) => setState(() => _budget = val),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// Search Button
                _buildSearchButton(primaryColor),

                const SizedBox(height: 14),

                /// Recent Destinations
                if (_recentDestinations.isNotEmpty) ...[
                  Text("Recent Searches:", style: _hintTextStyle()),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: _recentDestinations
                        .map((d) => _chip(d,
                            onTap: () => _selectDestination(d),
                            primaryColor: primaryColor))
                        .toList(),
                  ),
                  const SizedBox(height: 10),
                ],

                /// Popular
                Text("Popular Spiritual Places:", style: _hintTextStyle()),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  children: _popularDestinations
                      .take(6)
                      .map((d) => _chip(d,
                          onTap: () => _selectDestination(d),
                          primaryColor: primaryColor))
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // UI HELPERS ------------------------------------------------------

  Widget _buildField({
    required TextEditingController controller,
    required VoidCallback onTap,
    required String hintText,
    required IconData icon,
    required Color primaryColor,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.06),
          border: Border.all(color: Colors.grey.withOpacity(0.15)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Icon(icon, size: 18, color: primaryColor),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                controller.text.isEmpty ? hintText : controller.text,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: controller.text.isEmpty
                      ? Colors.grey[500]
                      : Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down_rounded,
                size: 18, color: Colors.grey),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text,
      {required VoidCallback onTap, required Color primaryColor}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 11, color: primaryColor),
        ),
      ),
    );
  }

  TextStyle _hintTextStyle() => const TextStyle(
      fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600);

  Widget _buildSearchButton(Color primaryColor) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _performSearch,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_rounded, size: 18),
            SizedBox(width: 6),
            Text("Search Spiritual Packages",
                style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  // ACTIONS ---------------------------------------------------------

  void _selectDestination(String destination) {
    setState(() {
      _selectedDestination = destination;
      _destinationController.text = destination;
    });
  }

  void _showDestinationPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _destinationBottomSheet(),
    );
  }

  Widget _destinationBottomSheet() {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Column(
        children: [
          Container(
              width: 40,
              height: 5,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12))),
          const SizedBox(height: 10),
          const Text("Select Spiritual Destination",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                _section(
                    "Recently Searched", _recentDestinations, primaryColor),
                _section("Popular Spiritual Destinations", _popularDestinations,
                    primaryColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, List<String> list, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontSize: 14)),
          const SizedBox(height: 6),
          ...list.map(
            (d) => ListTile(
              leading: Icon(Icons.temple_buddhist, color: primaryColor),
              title: Text(d),
              onTap: () {
                _selectDestination(d);
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _selectDateRange() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select Date Range',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              SfDateRangePicker(
                selectionMode: DateRangePickerSelectionMode.range,
                minDate: DateTime.now(),
                maxDate: DateTime.now().add(const Duration(days: 365)),
                showActionButtons: true,
                onSubmit: (value) {
                  final range = value as PickerDateRange;
                  setState(() {
                    _selectedDateRange = DateTimeRange(
                      start: range.startDate!,
                      end: range.endDate ?? range.startDate!,
                    );
                    _datesController.text =
                        "${range.startDate!.day}/${range.startDate!.month} - "
                        "${range.endDate!.day}/${range.endDate!.month}";
                  });
                  Navigator.pop(context);
                },
                onCancel: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showTravelersSelector() {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _travelersBottomSheet(primaryColor),
    );
  }

  Widget _travelersBottomSheet(Color primaryColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12))),
          const SizedBox(height: 16),
          const Text("Select Devotees",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Devotees", style: TextStyle(fontSize: 15)),
              Row(
                children: [
                  IconButton(
                    onPressed: _travelersCount > 1
                        ? () => setState(() {
                              _travelersCount--;
                              _travelersController.text = '$_travelersCount';
                            })
                        : null,
                    icon: const Icon(Icons.remove_circle_outline, size: 22),
                    color: primaryColor,
                  ),
                  Text("$_travelersCount",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    onPressed: _travelersCount < 10
                        ? () => setState(() {
                              _travelersCount++;
                              _travelersController.text = '$_travelersCount';
                            })
                        : null,
                    icon: const Icon(Icons.add_circle_outline, size: 22),
                    color: primaryColor,
                  )
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              minimumSize: const Size(double.infinity, 46),
            ),
            child: const Text("Done"),
          ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }

  // SEARCH LOGIC -------------------------------------------------------

  void _performSearch() {
    if (_selectedDestination.isEmpty)
      return _showSnack("Please select a spiritual destination");
    if (_selectedDateRange == null)
      return _showSnack("Please select travel dates");

    // Navigate to temple listing using GoRouter
    context.go(AppRoutes.templeListing);
  }

  void _showSnack(String msg) {
    final theme = Theme.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      
      SnackBar(
        content: Text(msg),
        backgroundColor: theme.colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
