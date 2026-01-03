import 'package:anand_dev/app/theme/theme_provider.dart';
import 'package:anand_dev/providers/bookings/booknow_provider.dart';
import 'package:anand_dev/providers/dummy_booking_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:anand_dev/routes/app_routes.dart';
import 'package:anand_dev/providers/auth_provider.dart';
import 'package:anand_dev/providers/onboarding_provider.dart';

import 'providers/booking_provider.dart';
import 'providers/festival_provider.dart';
import 'providers/pilgrimage_provider.dart';
import 'providers/temple_provider.dart';

void main() {
  runApp(const Ananddevocation());
}

class Ananddevocation extends StatelessWidget {
  const Ananddevocation({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ChangeNotifierProvider(create: (_) => TempleProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => PilgrimageProvider()),
        ChangeNotifierProvider(create: (_) => FestivalProvider()),
        ChangeNotifierProvider(create: (_) => DummyBookingProvider()),
        ChangeNotifierProvider(create: (_) => BookingNowProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'Anand Devocation',
            theme: themeProvider.getLightTheme(),
            darkTheme: themeProvider.getDarkTheme(),
            themeMode: themeProvider.themeMode,
            routerConfig: AppRoutes.router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
