import 'package:flutter/material.dart';
import '../core/services/local_storage_service.dart';

class AppStateProvider extends ChangeNotifier {
  final LocalStorageService _storage;
  AppStateProvider(this._storage);

  bool _onboardingSeen = false;
  bool get onboardingSeen => _onboardingSeen;

  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  String? _userEmail;
  String? get userEmail => _userEmail;

  Future<void> init() async {
    _onboardingSeen = await _storage.getOnboardingSeen();
    final saved = await _storage.getLocaleCode();
    if (saved != null) _locale = Locale(saved);

    // Load login state
    _isLoggedIn = await _storage.getLoginStatus();
    _userEmail = await _storage.getUserEmail();

    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingSeen = true;
    await _storage.setOnboardingSeen(true);
    notifyListeners();
  }

  Future<void> toggleLocale() async {
    _locale = (_locale.languageCode == 'en')
        ? const Locale('ar')
        : const Locale('en');
    await _storage.setLocaleCode(_locale.languageCode);
    notifyListeners();
  }

  Future<void> login(String email) async {
    _isLoggedIn = true;
    _userEmail = email;
    await _storage.setLoginStatus(true);
    await _storage.setUserEmail(email);
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _userEmail = null;
    await _storage.setLoginStatus(false);
    await _storage.setUserEmail(null);
    notifyListeners();
  }
}
