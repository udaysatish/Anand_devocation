import 'package:anand_dev/models/temple_model.dart';
import 'package:anand_dev/providers/bookings/booknow_screen.dart';
import 'package:anand_dev/screens/booking_screen.dart';
import 'package:anand_dev/screens/booking_screens/add0n_screen.dart';
import 'package:anand_dev/screens/booking_screens/booking_confirmation_screen.dart';
import 'package:anand_dev/screens/booking_screens/date_slot_screen.dart';
import 'package:anand_dev/screens/booking_screens/devotee_screen.dart';
import 'package:anand_dev/screens/bottom_nav_screens/profile_screen.dart';
import 'package:anand_dev/screens/festival_detail_screen.dart';
import 'package:anand_dev/screens/pilgrimage_detail_screen.dart';
import 'package:anand_dev/screens/templeBooking_screen.dart';
import 'package:anand_dev/screens/temple_screen.dart';
import 'package:anand_dev/screens/travel_detail_screen.dart';
import 'package:anand_dev/screens/trips/trip_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:anand_dev/screens/splash_screen.dart';
import 'package:anand_dev/screens/onboarding_screen.dart';
import 'package:anand_dev/screens/login_screen.dart';
import 'package:anand_dev/screens/register_screen.dart';
import 'package:anand_dev/screens/temple_listing_screen.dart';
import 'package:anand_dev/screens/booking_screens/payment_summary_screen.dart';
import 'package:anand_dev/screens/home_wrapperstate.dart';
import 'package:anand_dev/screens/theme_settings_screen.dart';
import 'package:anand_dev/screens/trips/my_trip_screen.dart';

import '../providers/bookings/book_confirm.dart';
import '../screens/temple_booking_confirmation_screen.dart';
import '../screens/temple_detail_screen.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  // Route names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String templeListing = '/temples';
  static const String templeDetail = '/temples/:templeId';
  static const String settingtheme = '/settings/theme';
  static const String pilgrimageDetail = '/pilgrimages/:pilgrimageId';
  static const String festivalDetail = '/festivals/:festivalId';
  static const String selectdateSlot = '/booking/date-slot';
  static const String devoteedetails = '/booking/devotee-details';
  static const String addOn = '/booking/add-ons';
  static const String paymentSummary = '/booking/payment-summary';
  static const String myTrips = '/my-trips';
  static const String tripDetail = '/my-trips/:tripId';
  static const String bookingConfirmation = '/booking/confirmation';
  static const String bookingScreen = '/booking';
  static const String templeScreen = '/temple-booking';
  static const String travelDetail = '/travel-detail';
  static const String templebooking = '/temple-booking';
  static const String profileScreen = '/profile-screen';

  // GoRouter configuration
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: splash,
    routes: [
      // Splash Screen
      GoRoute(
        path: splash,
        name: 'splash',
        pageBuilder: (context, state) => const MaterialPage(
          child: SplashScreen(),
        ),
      ),

      // Onboarding
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        pageBuilder: (context, state) => const MaterialPage(
          child: OnboardingScreen(),
        ),
      ),

      // Auth Routes
      GoRoute(
        path: login,
        name: 'login',
        pageBuilder: (context, state) => const MaterialPage(
          child: LoginScreen(),
        ),
      ),
      GoRoute(
        path: register,
        name: 'register',
        pageBuilder: (context, state) => const MaterialPage(
          child: RegisterScreen(),
        ),
      ),

      // Home
      GoRoute(
        path: home,
        name: 'home',
        pageBuilder: (context, state) => const MaterialPage(
          child: HomeWrapper(),
        ),
      ),

      //Profile Screen
      GoRoute(
        path: profileScreen,
        name: 'profileScreen',
        pageBuilder: (context, state) => const MaterialPage(
          child: ProfileScreen(),
        ),
      ),

      // Temple Listing - FIXED
      GoRoute(
        path: templeListing,
        name: 'templeListing',
        pageBuilder: (context, state) => MaterialPage(
          child: TempleListingScreen(),
        ),
      ),

      // Temple Detail with parameter
      GoRoute(
        path: templeDetail,
        name: 'templeDetail',
        pageBuilder: (context, state) {
          final templeId = state.pathParameters['templeId']!;
          return MaterialPage(
            child: TempleDetailScreen(templeId: templeId),
          );
        },
      ),

      // Booking Routes
      GoRoute(
        path: bookingScreen,
        name: 'bookingScreen',
        pageBuilder: (context, state) => const MaterialPage(
          child: BookingScreen(),
        ),
      ),

      // Date Slot Selection
      GoRoute(
        path: selectdateSlot,
        name: 'selectdateSlot',
        pageBuilder: (context, state) => const MaterialPage(
          child: SelectDateSlotScreen(),
        ),
      ),

      // Devotee Details
      GoRoute(
        path: devoteedetails,
        name: 'devoteedetails',
        pageBuilder: (context, state) => const MaterialPage(
          child: DevoteeDetailsScreen(),
        ),
      ),

      // Add-ons
      GoRoute(
        path: addOn,
        name: 'addOn',
        pageBuilder: (context, state) => const MaterialPage(
          child: AddOnsScreen(),
        ),
      ),

      // Payment Summary
      GoRoute(
        path: paymentSummary,
        name: 'paymentSummary',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>? ?? {};
          return MaterialPage(
            child: PaymentSummaryScreen(
              templeId: args['templeId'] as String?,
              templeName: args['templeName'] as String?,
              darshanOption: args['darshanOption'] as DarshanOption?,
              selectedDate: args['selectedDate'] as DateTime?,
              numberOfPersons: args['numberOfPersons'] as int?,
              totalAmount: args['totalAmount'] as double?,
            ),
          );
        },
      ),

      // Temple Booking Screen with arguments
      GoRoute(
        path: templeScreen,
        name: 'templeScreen',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>?;
          return MaterialPage(
            child: TempleScreen(
              temple: args?['temple'],
              selectedDarshanOption: args?['selectedDarshanOption'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/temple-booking',
        name: 'templeBooking',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return TempleBookingScreen(
            temple: extra['temple'] as Temple,
            darshanOption: extra['darshanOption'] as DarshanOption,
            selectedDate: extra['selectedDate'] as DateTime,
          );
        },
      ),
      GoRoute(
        path: '/book-now',
        name: 'bookNow',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return BookNowScreen(
            templeId: extra['templeId'],
            darshanOptionId: extra['darshanOptionId'],
            selectedDate: extra['selectedDate'],
            includeHotelStay: extra['includeHotelStay'] ?? false,
            tripDays: extra['tripDays'] ?? 1,
            hotelOption: extra['hotelOption'],
          );
        },
      ),
      GoRoute(
        path: '/booking-confirmation',
        name: 'bookingConfirmation',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return BookingConfirmationNowScreen(
            temple: extra['temple'],
            darshanOption: extra['darshanOption'],
          );
        },
      ),

      // Theme Settings
      GoRoute(
        path: settingtheme,
        name: 'settingtheme',
        pageBuilder: (context, state) => const MaterialPage(
          child: ThemeSettingsScreen(),
        ),
      ),

      // Pilgrimage Detail with parameter
      GoRoute(
        path: pilgrimageDetail,
        name: 'pilgrimageDetail',
        pageBuilder: (context, state) {
          final pilgrimageId = state.pathParameters['pilgrimageId']!;
          return MaterialPage(
            child: PilgrimageDetailScreen(packageId: pilgrimageId),
          );
        },
      ),

      // Festival Detail with parameter
      GoRoute(
        path: festivalDetail,
        name: 'festivalDetail',
        pageBuilder: (context, state) {
          final festivalId = state.pathParameters['festivalId']!;
          return MaterialPage(
            child: FestivalDetailScreen(festivalId: festivalId),
          );
        },
      ),

      // My Trips
      GoRoute(
        path: myTrips,
        name: 'myTrips',
        pageBuilder: (context, state) => const MaterialPage(
          child: MyTripsScreen(),
        ),
        routes: [
          // Trip Detail as nested route
          GoRoute(
            path: ':tripId',
            name: 'tripDetail',
            pageBuilder: (context, state) {
              final tripId = state.pathParameters['tripId']!;
              return MaterialPage(
                child: TripDetailScreen(tripId: tripId),
              );
            },
          ),
        ],
      ),

      // Travel Detail
      GoRoute(
        path: travelDetail,
        name: 'travelDetail',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>? ?? {};
          return MaterialPage(
            child: TravelDetailScreen(
              templeId: args['templeId'] as String? ?? '',
              templeName: args['templeName'] as String? ?? '',
              travelOption: args['travelOption'],
              selectedDate:
                  (args['selectedDate'] as DateTime?) ?? DateTime.now(),
              selectedTimeSlot: args['selectedTimeSlot'] as String? ?? '',
              darshanOption: args['darshanOption'],
            ),
          );
        },
      ),

      // Booking Confirmation
      // GoRoute(
      //   path: bookingConfirmation,
      //   name: 'bookingConfirmation',
      //   pageBuilder: (context, state) => MaterialPage(
      //     child: BookingConfirmationScreen(),
      //   ),
      // ),
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(
          child: Text('No route defined for ${state.uri.toString()}'),
        ),
      ),
    ),
  );

  // Helper methods for navigation
  static void go(BuildContext context, String name,
      {Map<String, String>? params, Object? extra}) {
    context.goNamed(name, pathParameters: params ?? {}, extra: extra);
  }

  static void push(BuildContext context, String name,
      {Map<String, String>? params, Object? extra}) {
    context.pushNamed(name, pathParameters: params ?? {}, extra: extra);
  }

  static void pop(BuildContext context) {
    context.pop();
  }

  static String location(String name, {Map<String, String>? params}) {
    return GoRouter.of(navigatorKey.currentContext!)
        .namedLocation(name, pathParameters: params ?? {});
  }
}
