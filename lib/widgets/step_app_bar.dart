import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class StepAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final int step;
  final int totalSteps;
  final bool showBack;

  const StepAppBar({
    super.key,
    required this.title,
    required this.step,
    required this.totalSteps,
    this.showBack = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(112);

  @override
  Widget build(BuildContext context) {
    final progress = totalSteps > 0 ? step / totalSteps : 0.0;

    return AppBar(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      automaticallyImplyLeading: showBack,
      title: const SizedBox.shrink(),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(52),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
          child: Column(
            children: [
              Text(
                'Step $step of $totalSteps',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: SizedBox(
                  width: double.infinity,
                  child: LinearProgressIndicator(
                    minHeight: 6,
                    value: progress.clamp(0.0, 1.0),
                    backgroundColor: AppColors.border,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.orange,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
