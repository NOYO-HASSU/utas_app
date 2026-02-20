import 'package:flutter/material.dart';
import 'package:animations/animations.dart';

import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/dashboard/dashboard_screen.dart';
import '../../screens/consultation/department_selection_screen.dart';
import '../../models/consultation_request.dart';
import '../../screens/consultation/consultation_request_screen.dart';
import '../../screens/consultation/consultation_message_screen.dart';
import '../../screens/response/consultation_reply_screen.dart';
import '../../screens/guides/guides_screen.dart';
import '../../screens/consulting_bank/consulting_bank_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const dashboard = '/dashboard';
  static const departmentSelection = '/department-selection';
  static const consultationRequest = '/consultation-request';
  static const consultationMessage = '/consultation-message';
  static const consultationReply = '/consultation-reply';
  static const guides = '/guides';
  static const consultingBank = '/consulting-bank';

  static Route<dynamic> _buildSlideRoute({
    required RouteSettings settings,
    required Widget page,
  }) {
    return PageRouteBuilder(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 240),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;
    bool useSlideTransition = false;
    switch (settings.name) {
      case AppRoutes.splash:
        page = const SplashScreen();
        break;
      case AppRoutes.onboarding:
        page = const OnboardingScreen();
        break;
      case AppRoutes.dashboard:
        page = const DashboardScreen();
        break;
      case AppRoutes.departmentSelection:
        final args = settings.arguments;
        final DepartmentType? dept = args is DepartmentType ? args : null;
        page = DepartmentSelectionScreen(initialDepartment: dept);
        useSlideTransition = true;
        break;
      case AppRoutes.consultationRequest:
        page = const ConsultationRequestScreen();
        useSlideTransition = true;
        break;
      case AppRoutes.consultationMessage:
        page = const ConsultationMessageScreen();
        useSlideTransition = true;
        break;
      case AppRoutes.consultationReply:
        page = const ConsultationReplyScreen();
        break;
      case AppRoutes.guides:
        page = const GuidesScreen();
        break;
      case AppRoutes.consultingBank:
        page = const ConsultingBankScreen();
        break;
      default:
        page = const SplashScreen();
    }

    if (useSlideTransition) {
      return _buildSlideRoute(settings: settings, page: page);
    }

    return PageRouteBuilder(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 200),
      reverseTransitionDuration: const Duration(milliseconds: 150),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        return FadeThroughTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          fillColor: Colors.transparent,
          child: child,
        );
      },
    );
  }
}
