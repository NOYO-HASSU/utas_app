import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const _kOnboardingSeen = 'onboarding_seen';
  static const _kLocale = 'locale_code';
  static const _kLoginStatus = 'login_status';
  static const _kUserEmail = 'user_email';

  Future<bool> getOnboardingSeen() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getBool(_kOnboardingSeen) ?? false;
  }

  Future<void> setOnboardingSeen(bool value) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_kOnboardingSeen, value);
  }

  Future<String?> getLocaleCode() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kLocale);
  }

  Future<void> setLocaleCode(String code) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kLocale, code);
  }

  Future<bool> getLoginStatus() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getBool(_kLoginStatus) ?? false;
  }

  Future<void> setLoginStatus(bool value) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_kLoginStatus, value);
  }

  Future<String?> getUserEmail() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kUserEmail);
  }

  Future<void> setUserEmail(String? email) async {
    final sp = await SharedPreferences.getInstance();
    if (email == null) {
      await sp.remove(_kUserEmail);
    } else {
      await sp.setString(_kUserEmail, email);
    }
  }
}
