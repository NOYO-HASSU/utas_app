import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_routes.dart';
import 'core/services/local_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_localizations.dart';
import 'providers/app_state_provider.dart';
import 'providers/consultation_provider.dart';
import 'providers/notification_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/consultation/consultation_request_screen.dart';
import 'screens/response/consultation_reply_screen.dart';
import 'screens/guides/guides_screen.dart';
import 'screens/consulting_bank/consulting_bank_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UOApp());
}

class UOApp extends StatelessWidget {
  const UOApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppStateProvider(LocalStorageService())..init(),
        ),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => ConsultationProvider()),
      ],
      child: Consumer<AppStateProvider>(
        builder: (context, app, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            locale: app.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: AppRoutes.splash,
            routes: {
              AppRoutes.splash: (_) => const SplashScreen(),
              AppRoutes.onboarding: (_) => const OnboardingScreen(),
              AppRoutes.dashboard: (_) => const DashboardScreen(),
              AppRoutes.consultationRequest: (_) =>
                  const ConsultationRequestScreen(),
              AppRoutes.consultationReply: (_) =>
                  const ConsultationReplyScreen(),
              AppRoutes.guides: (_) => const GuidesScreen(),
              AppRoutes.consultingBank: (_) => const ConsultingBankScreen(),
            },
          );
        },
      ),
    );
  }
}
