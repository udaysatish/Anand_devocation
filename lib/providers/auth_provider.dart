import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isFirstLaunch = true;
  String? _userName;
  String? _userEmail;
  String? _userMobile;
  DateTime? _userRegisteredAt;

  bool get isLoggedIn => _isLoggedIn;
  bool get isFirstLaunch => _isFirstLaunch;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userMobile => _userMobile;
  DateTime? get userRegisteredAt => _userRegisteredAt;

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    // You need to get all values BEFORE notifying listeners
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _isFirstLaunch = prefs.getBool('isFirstLaunch') ?? true;
    _userName = prefs.getString('userName');
    _userEmail = prefs.getString('userEmail');
    _userMobile = prefs.getString('userMobile');

    final registeredAtString = prefs.getString('userRegisteredAt');
    if (registeredAtString != null) {
      _userRegisteredAt = DateTime.parse(registeredAtString);
    }

    // Only notify after all values are set
    notifyListeners();
  }

  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userEmail', email);
    _isLoggedIn = true;
    _userEmail = email;
    notifyListeners();
  }

  Future<void> register({
    required String name,
    required String mobile,
    required String email,
    required String password,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
    await prefs.setString('userMobile', mobile);
    await prefs.setString('userRegisteredAt', DateTime.now().toIso8601String());

    _isLoggedIn = true;
    _userName = name;
    _userEmail = email;
    _userMobile = mobile;
    _userRegisteredAt = DateTime.now();

    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    _isLoggedIn = false;
    _userName = null;
    _userEmail = null;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstLaunch', false);
    _isFirstLaunch = false;
    notifyListeners();
  }
}
