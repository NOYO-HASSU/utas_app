import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/app_localizations.dart';
import '../../providers/notification_provider.dart';
import '../../widgets/uo_appbar.dart';
import '../../widgets/lang_switch_fab.dart';
import '../../widgets/video_card.dart';
import '../../widgets/dashboard_card.dart';
import '../../widgets/bottom_nav.dart';
import '../../core/constants/app_routes.dart';
import '../guides/guides_screen.dart';
import '../settings/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _tabIndex = 0;

  Future<bool> _onWillPop(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: [Colors.white, AppColors.orange.withValues(alpha: 0.05)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.orange.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.exit_to_app,
                  size: 32,
                  color: AppColors.orange,
                ),
              ),
              const SizedBox(height: 20),

              // Title
              const Text(
                'Exit App?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Content
              const Text(
                'Are you sure you want to exit the application?',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.textPrimary,
                        side: const BorderSide(
                          color: AppColors.border,
                          width: 2,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Exit',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final notif = context.watch<NotificationProvider>();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop(context);
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        floatingActionButton: const LangSwitchFab(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: SafeArea(
          child: Column(
            children: [
              UOAppBar(
                unreadCount: notif.unreadCount,
                onNotificationTap: () => _openNotificationsSheet(context),
              ),
              Expanded(
                child: IndexedStack(
                  index: _tabIndex,
                  children: const [_HomeTab(), _FormsTab(), SettingsScreen()],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNav(
          currentIndex: _tabIndex,
          onChanged: (i) => setState(() => _tabIndex = i),
          labels: (t.t('home'), t.t('forms'), 'Settings'),
        ),
      ),
    );
  }

  void _openNotificationsSheet(BuildContext context) {
    final notif = context.read<NotificationProvider>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 46,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6EAF2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      'Notifications',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => notif.markAllRead(),
                      child: Text(
                        'Mark all as read',
                        style: TextStyle(
                          color: AppColors.blue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...notif.items.map((n) {
                  final badgeColor = switch (n.type.name) {
                    'system' => const Color(0xFF3B82F6),
                    'alert' => AppColors.orange,
                    _ => const Color(0xFF22C55E),
                  };
                  final badgeText = switch (n.type.name) {
                    'system' => 'System',
                    'alert' => 'Alert',
                    _ => 'Academic',
                  };

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F9FC),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              color: badgeColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            n.title,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: n.read
                                  ? FontWeight.w500
                                  : FontWeight.w800,
                              height: 1.35,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (!n.read)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.orange,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 6),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const VideoCard(),
          const SizedBox(height: 16),

          DashboardCard(
            iconBg: const Color(0xFFEAF1FF),
            icon: Icons.assignment_outlined,
            formId: 'FORMID:CR-2024',
            title: t.t('consultation_request_form'),
            subtitle:
                'Connect with academic advisors for personalized guidance on your degree path and career goals.',
            primaryLabel: t.t('next'),
            onPrimaryTap: () =>
                Navigator.pushNamed(context, AppRoutes.consultationRequest),
          ),

          const SizedBox(height: 14),

          DashboardCard(
            iconBg: const Color(0xFFFFF1E6),
            icon: Icons.chat_bubble_outline,
            badgeText: '3 New',
            title: t.t('response_form'),
            subtitle: 'A dedicated form for replying to submitted inquiries.',
            primaryLabel: t.t('view_all_responses'),
            primaryOutlined: true,
            onPrimaryTap: () =>
                Navigator.pushNamed(context, AppRoutes.consultationReply),
          ),

          const SizedBox(height: 14),

          DashboardCard(
            iconBg: const Color(0xFFE8F5E9),
            icon: Icons.account_balance_outlined,
            title: 'Consulting Bank',
            subtitle:
                'Browse through past consultations and guidance documents.',
            primaryLabel: 'View Archive',
            primaryOutlined: true,
            onPrimaryTap: () =>
                Navigator.pushNamed(context, AppRoutes.consultingBank),
          ),

          const SizedBox(height: 18),
          const GuidesScreen(inline: true),
        ],
      ),
    );
  }
}

class _FormsTab extends StatelessWidget {
  const _FormsTab();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Forms',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),

          DashboardCard(
            iconBg: const Color(0xFFEAF1FF),
            icon: Icons.assignment_outlined,
            formId: 'FORMID:CR-2024',
            title: t.t('consultation_request_form'),
            subtitle: 'Submit a new consultation request.',
            primaryLabel: t.t('next'),
            onPrimaryTap: () =>
                Navigator.pushNamed(context, AppRoutes.consultationRequest),
          ),
          const SizedBox(height: 14),

          DashboardCard(
            iconBg: const Color(0xFFFFF1E6),
            icon: Icons.chat_bubble_outline,
            badgeText: '3 New',
            title: t.t('response_form'),
            subtitle: 'Reply to pending inquiries.',
            primaryLabel: t.t('next'),
            onPrimaryTap: () =>
                Navigator.pushNamed(context, AppRoutes.consultationReply),
          ),
        ],
      ),
    );
  }
}
