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
    final (home, forms, consultingBank) = labels;

    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFFF7F9FC), Color(0xFFFFFFFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: NavigationBar(
        height: 56, // ~30% smaller than default (~80)
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedIndex: currentIndex,
        onDestinationSelected: onChanged,
        // No background highlight for selected destination
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.grid_view_rounded, color: Color(0xFF9AA7BD)),
            selectedIcon: const Icon(
              Icons.grid_view_rounded,
              color: AppColors.orange,
            ),
            label: home,
          ),
          NavigationDestination(
            icon: const Icon(
              Icons.description_outlined,
              color: Color(0xFF9AA7BD),
            ),
            selectedIcon: const Icon(
              Icons.description_outlined,
              color: AppColors.orange,
            ),
            label: forms,
          ),
          NavigationDestination(
            icon: const Icon(
              Icons.account_balance_outlined,
              color: Color(0xFF9AA7BD),
            ),
            selectedIcon: const Icon(
              Icons.account_balance_outlined,
              color: AppColors.orange,
            ),
            label: consultingBank,
          ),
        ],
      ),
    );
  }
}
