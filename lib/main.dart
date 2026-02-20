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
            // builder: (context, child) {
            //   return DecoratedBox(
            //     decoration: const BoxDecoration(
            //       gradient: LinearGradient(
            //         begin: Alignment.centerLeft,
            //         end: Alignment.centerRight,
            //         colors: [
            //           Color(0xFFF1B07A),
            //           Color(0xFFF6F1EC),
            //           Color(0xFFD7E6F1),
            //           Color(0xFF6C82B6),
            //         ],
            //         stops: [0.0, 0.42, 0.7, 1.0],
            //       ),
            //     ),
            //     child: SizedBox.expand(child: child ?? const SizedBox.shrink()),
            //   );
            // },
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
