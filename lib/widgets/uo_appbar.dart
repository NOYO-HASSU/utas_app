import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/utils/app_localizations.dart';

class UOAppBar extends StatelessWidget {
  final int unreadCount;
  final VoidCallback onNotificationTap;

  const UOAppBar({
    super.key,
    required this.unreadCount,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 42),
          Expanded(
            child: Center(
              child: SizedBox(
                width: 88,
                height: 48,
                // decoration: BoxDecoration(
                //   borderRadius: BorderRadius.circular(14),
                //   color: const Color(0xFFF2F5FB),
                //   border: Border.all(color: AppColors.border),
                // ),
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Image(image: AssetImage('assets/images/logo.png')),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onNotificationTap,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: const Color(0xFFF7F9FC),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.blue,
                  ),
                ),
                if (unreadCount > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.orange,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Text(
                        unreadCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
