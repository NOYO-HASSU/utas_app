import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChanged;
  final (String, String, String) labels;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onChanged,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      left: false,
      right: false,
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.zero,
          border: Border.all(color: AppColors.white),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            navigationBarTheme: const NavigationBarThemeData(
              backgroundColor: Colors.transparent,
              indicatorColor: Colors.transparent,
              elevation: 0,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
            ),
          ),
          child: NavigationBar(
            height: 56,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedIndex: currentIndex,
            onDestinationSelected: onChanged,
            indicatorColor: Colors.transparent,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
            destinations: [
              NavigationDestination(
                icon: const Icon(
                  Icons.grid_view_rounded,
                  color: Color(0xFF9AA7BD),
                ),
                selectedIcon: const Icon(
                  Icons.grid_view_rounded,
                  color: AppColors.orange,
                ),
                label: '',
              ),
              NavigationDestination(
                icon: const Icon(
                  Icons.account_balance,
                  color: Color(0xFF9AA7BD),
                ),
                selectedIcon: const Icon(
                  Icons.account_balance_outlined,
                  color: AppColors.orange,
                ),
                label: '',
              ),
              NavigationDestination(
                icon: const Icon(
                  Icons.settings_outlined,
                  color: Color(0xFF9AA7BD),
                ),
                selectedIcon: const Icon(
                  Icons.settings,
                  color: AppColors.orange,
                ),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
