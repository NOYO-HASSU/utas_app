import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const _kOnboardingSeen = 'onboarding_seen';
  static const _kLocale = 'locale_code';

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
}
