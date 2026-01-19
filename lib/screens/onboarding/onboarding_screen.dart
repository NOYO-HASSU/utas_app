import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/app_localizations.dart';
import '../../providers/app_state_provider.dart';
import '../../widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<AppStateProvider>().completeOnboarding();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                children: [
                  _FirstBrandPage(
                    title: '',
                    subtitle: 'CONSULTATION & RESPONSE',
                    buttonLabel: t.t('next'),
                    onNext: () => _controller.nextPage(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOut,
                    ),
                  ),
                  _FeaturePage(
                    icon: Icons.school_outlined,
                    title: 'Academic Excellence',
                    subtitle:
                        'Access world-class education resources and manage your academic journey with ease.',
                    buttonLabel: t.t('next'),
                    onNext: () => _controller.nextPage(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOut,
                    ),
                    dotIndex: 0,
                  ),
                  _FeaturePage(
                    icon: Icons.computer_outlined,
                    title: 'Digital Campus Services',
                    subtitle:
                        'Submit requests, track responses, and stay updated with the latest university announcements.',
                    buttonLabel: 'Get Started',
                    onNext: _finish,
                    orangeButton: true,
                    dotIndex: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FirstBrandPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onNext;

  const _FirstBrandPage({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 36, 22, 28),
      child: Column(
        children: [
          const Spacer(),
          const SizedBox(
            width: 84,
            height: 84,
            child: Image(image: AssetImage('assets/images/logo.png')),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12.5,
              letterSpacing: 2.2,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          PrimaryButton(
            label: buttonLabel,
            onTap: onNext,
            background: AppColors.blue,
          ),
        ],
      ),
    );
  }
}

class _FeaturePage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onNext;
  final bool orangeButton;
  final int dotIndex;

  const _FeaturePage({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onNext,
    required this.dotIndex,
    this.orangeButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 34, 22, 28),
      child: Column(
        children: [
          const Spacer(),
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [const Color(0xFFF4F7FF), const Color(0xFFFFFFFF)],
              ),
            ),
            child: Center(child: Icon(icon, size: 54, color: AppColors.blue)),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 18),
          _Dots(activeIndex: dotIndex),
          const Spacer(),
          PrimaryButton(
            label: buttonLabel,
            onTap: onNext,
            background: orangeButton ? AppColors.orange : AppColors.blue,
            trailingIcon: Icons.arrow_forward_rounded,
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  final int activeIndex;
  const _Dots({required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(2, (i) {
        final isActive = i == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppColors.blue : AppColors.dotInactive,
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}
