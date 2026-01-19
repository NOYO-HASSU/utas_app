import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static const supportedLocales = [Locale('en'), Locale('ar')];

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _strings = {
    'en': {
      'home': 'Home',
      'forms': 'Forms',
      'profile': 'Profile',
      'university_portal': 'University Portal',
      'sultanate': 'SULTANATE OF OMAN',
      'welcome_message': 'WELCOME MESSAGE',
      'message_from_dean': 'A Message from the Dean',
      'consultation_request_form': 'Consultation Request Form',
      'next': 'NEXT',
      'response_form': 'Response Form',
      'view_all_responses': 'View All Responses',
      'guides_announcements': 'GUIDES & ANNOUNCEMENTS',
      'see_all': 'See All',
      'new_request': 'New Request',
      'submit_request': 'Submit Request',
      'name_optional': 'Name (Optional)',
      'academic_number': 'Academic Number',
      'major': 'Major',
      'consultation_type': 'Consultation Type',
      'career_counseling': 'Career counseling',
      'educational_counseling': 'Educational counseling',
      'your_response': 'Your Response',
      'send_response': 'Send Response',
      'save_as_draft': 'Save as Draft',
    },
    'ar': {
      'home': 'الرئيسية',
      'forms': 'النماذج',
      'profile': 'الملف الشخصي',
      'university_portal': 'بوابة الجامعة',
      'sultanate': 'سلطنة عُمان',
      'welcome_message': 'رسالة ترحيبية',
      'message_from_dean': 'رسالة من العميد',
      'consultation_request_form': 'نموذج طلب استشارة',
      'next': 'التالي',
      'response_form': 'نموذج الرد',
      'view_all_responses': 'عرض كل الردود',
      'guides_announcements': 'الأدلة والإعلانات',
      'see_all': 'عرض الكل',
      'new_request': 'طلب جديد',
      'submit_request': 'إرسال الطلب',
      'name_optional': 'الاسم (اختياري)',
      'academic_number': 'الرقم الأكاديمي',
      'major': 'التخصص',
      'consultation_type': 'نوع الاستشارة',
      'career_counseling': 'إرشاد مهني',
      'educational_counseling': 'إرشاد أكاديمي',
      'your_response': 'ردّك',
      'send_response': 'إرسال الرد',
      'save_as_draft': 'حفظ كمسودة',
    },
  };

  String t(String key) => _strings[locale.languageCode]![key] ?? key;
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
    (l) => l.languageCode == locale.languageCode,
  );

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
