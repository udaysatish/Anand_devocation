import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme/theme_provider.dart';
import '../../models/booking_model.dart';
import '../../providers/dummy_booking_provider.dart';
import '../../routes/app_routes.dart';

class DevoteeDetailsScreen extends StatefulWidget {
  const DevoteeDetailsScreen({super.key});

  @override
  State<DevoteeDetailsScreen> createState() => _DevoteeDetailsScreenState();
}

class _DevoteeDetailsScreenState extends State<DevoteeDetailsScreen> {
  final List<DevoteeInfo> _devotees = [];
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Initialize with one devotee by default
    _devotees.add(DevoteeInfo(fullName: '', age: 0));
  }

  void _addDevotee() {
    setState(() {
      _devotees.add(DevoteeInfo(fullName: '', age: 0));
    });
  }

  void _removeDevotee(int index) {
    if (_devotees.length > 1) {
      setState(() {
        _devotees.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<DummyBookingProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = themeProvider.currentTheme;
    final primaryColor = themeProvider.primaryColor;
    final surfaceColor = themeProvider.surfaceColor;
    final onSurfaceColor = themeProvider.onSurfaceColor;

    return Scaffold(
      backgroundColor: themeProvider.backgroundColor,
      appBar: AppBar(
        title: const Text('Devotee Details'),
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: _devotees.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Devotee ${index + 1}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: onSurfaceColor,
                                ),
                              ),
                              if (_devotees.length > 1)
                                IconButton(
                                  onPressed: () => _removeDevotee(index),
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Full Name',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            onChanged: (value) {
                              _devotees[index].fullName = value;
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter full name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Age',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              prefixIcon: Icon(Icons.cake_outlined),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              _devotees[index].age = int.tryParse(value) ?? 0;
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter age';
                              }
                              final age = int.tryParse(value);
                              if (age == null || age <= 0 || age > 120) {
                                return 'Please enter valid age';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          ExpansionTile(
                            title: Text(
                              'ID Proof (Optional)',
                              style: TextStyle(
                                fontSize: 14,
                                color: onSurfaceColor.withOpacity(0.8),
                              ),
                            ),
                            children: [
                              const SizedBox(height: 8),
                              DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  labelText: 'ID Proof Type',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  prefixIcon: Icon(Icons.badge_outlined),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'Aadhar',
                                    child: Text('Aadhar Card'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'PAN',
                                    child: Text('PAN Card'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Passport',
                                    child: Text('Passport'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Voter',
                                    child: Text('Voter ID'),
                                  ),
                                ],
                                onChanged: (value) {
                                  _devotees[index].idProofType = value;
                                },
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                decoration: InputDecoration(
                                  labelText: 'ID Proof Number',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  prefixIcon: Icon(Icons.numbers_outlined),
                                ),
                                onChanged: (value) {
                                  _devotees[index].idProofNumber = value;
                                },
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Add Devotee Button
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                child: OutlinedButton(
                  onPressed: _addDevotee,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: primaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add,
                        color: primaryColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Add Another Devotee',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Continue Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Save devotee details to provider
                      for (int i = 0; i < _devotees.length; i++) {
                        bookingProvider.addDevotee(_devotees[i]);
                      }
                      Navigator.pushNamed(
                        context,
                        AppRoutes.addOn,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Continue to Add-ons (${_devotees.length} ${_devotees.length == 1 ? 'devotee' : 'devotees'})',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
