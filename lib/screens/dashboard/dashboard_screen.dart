import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'package:provider/provider.dart';
import 'package:utas_app/screens/consulting_bank/consulting_bank_screen.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/app_localizations.dart';
import '../../models/consultation_request.dart';
import '../../providers/notification_provider.dart';
import '../../widgets/uo_appbar.dart';
// import '../../widgets/dashboard_card.dart';
import '../../widgets/bottom_nav.dart';
// import '../../widgets/announcement_section.dart';
import '../consultation/department_selection_screen.dart';
// import '../guides/guides_screen.dart';
import '../settings/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _tabIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _tabIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
                  color: AppColors.black,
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
                        foregroundColor: AppColors.darkBlue,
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
                          color: AppColors.black,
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
        backgroundColor: const Color(0xFFF6F8FC),
        // extendBody: true,
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              UOAppBar(
                unreadCount: notif.unreadCount,
                onNotificationTap: () => _openNotificationsSheet(context),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (i) {
                    if (_tabIndex != i) {
                      setState(() => _tabIndex = i);
                    }
                  },
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _HomeTab(onTabChange: _handleTabChange),
                    const ConsultingBankScreen(),
                    const SettingsScreen(),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNav(
          currentIndex: _tabIndex,
          onChanged: _handleTabChange,
          labels: (t.t('Home'), t.t('Consulting Bank'), t.t('Settings')),
        ),
      ),
    );
  }

  void _handleTabChange(int index) {
    if (index == _tabIndex) return;
    setState(() => _tabIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void _openNotificationsSheet(BuildContext context) {
    final notif = context.read<NotificationProvider>();

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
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
                    color: AppColors.white.withAlpha(100),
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
                        color: AppColors.black,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => notif.markAllRead(),
                      child: Text(
                        'Mark all as read',
                        style: TextStyle(
                          color: AppColors.darkBlue,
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
                      color: AppColors.white,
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
                              color: AppColors.black,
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
  final ValueChanged<int> onTabChange;

  const _HomeTab({required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    const departmentCards = [
      _DepartmentCardData(
        title: 'Graduate Follow-up',
        subtitle:
            'Track your alumni journey and see where your degree can take you.',
        buttonLabel: 'Track Success',
        imageAsset: 'assets/images/graduate-follow-up.png',
        cardColor: Color(0xFFEAF2FF),
        buttonColor: Color(0xFF3B82F6),
        departmentType: DepartmentType.graduateFollowUp,
      ),
      _DepartmentCardData(
        title: 'Job Training',
        subtitle:
            'Register for workshops and master the skills employers are looking for.',
        buttonLabel: 'View Workshops',
        imageAsset: 'assets/images/job-training.png',
        cardColor: Color(0xFFEAF9F0),
        buttonColor: Color(0xFF22C55E),
        departmentType: DepartmentType.jobTraining,
      ),
      _DepartmentCardData(
        title: 'Career Guidance',
        subtitle: 'Book a 1-on-1 session with our expert career counselors.',
        buttonLabel: 'Book Session',
        imageAsset: 'assets/images/career-guidance.png',
        cardColor: Color(0xFFFFF1E6),
        buttonColor: Color(0xFFF08020),
        departmentType: DepartmentType.careerGuidance,
      ),
    ];

    final resources = [
      _UpdateItem(
        title: 'Consultation Bank',
        subtitle: 'Browse previous consultations and guidance.',
        icon: Icons.account_balance_outlined,
        accent: AppColors.darkBlue,
        onTap: () => onTabChange(1),
      ),
      const _UpdateItem(
        title: 'Work Guides',
        subtitle: 'Career resources and professional tips.',
        icon: Icons.menu_book_rounded,
        accent: Color(0xFF3B82F6),
      ),
      const _UpdateItem(
        title: 'Bulletins',
        subtitle: 'Latest campus announcements and updates.',
        icon: Icons.campaign_outlined,
        accent: Color(0xFF22C55E),
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // AnnouncementSection(
          //   items: const [
          //     AnnouncementItem(
          //       title: 'Spring Semester Registration Opens',
          //       subtitle:
          //           'Course registration begins Feb 12. Check your academic plan before submitting.',
          //       date: 'Feb 7, 2026',
          //       icon: Icons.event_available_outlined,
          //       accent: AppColors.blue,
          //       isNew: true,
          //     ),
          //     AnnouncementItem(
          //       title: 'Library Hours Updated',
          //       subtitle:
          //           'The main library will close at 6:00 PM during midterm week.',
          //       date: 'Feb 6, 2026',
          //       icon: Icons.local_library_outlined,
          //       accent: AppColors.orange,
          //     ),
          //     AnnouncementItem(
          //       title: 'Career Center Workshops',
          //       subtitle:
          //           'New resume and interview sessions are now available for booking.',
          //       date: 'Feb 4, 2026',
          //       icon: Icons.work_outline,
          //       accent: AppColors.darkBlue,
          //     ),
          //   ],
          //   onViewAll: () {},
          // ),
          const SizedBox(height: 4),
          const Text(
            'Ready to level up your career?',
            style: TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Discover your next professional step today.',
            style: TextStyle(color: AppColors.textSecondary, height: 1.4),
          ),
          const SizedBox(height: 14),
          ...departmentCards.map(
            (card) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OpenContainer(
                transitionType: ContainerTransitionType.fade,
                transitionDuration: const Duration(milliseconds: 200),
                closedElevation: 0,
                openElevation: 0,
                closedColor: Colors.transparent,
                openColor: AppColors.white,
                closedShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                openShape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                onClosed: (result) {},
                closedBuilder: (context, openContainer) =>
                    _DepartmentActionCard(data: card, onTap: openContainer),
                openBuilder: (context, _) => DepartmentSelectionScreen(
                  initialDepartment: card.departmentType,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                'Resources',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.darkBlue,
                  textStyle: const TextStyle(fontWeight: FontWeight.w700),
                ),
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ...resources.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _UpdateTile(item: item),
            ),
          ),
          const SizedBox(height: 8),

          // const SizedBox(height: 14),

          // DashboardCard(
          //   iconBg: const Color(0xFFFFF1E6),
          //   icon: Icons.chat_bubble_outline,
          //   badgeText: '3 New',
          //   title: t.t('response_form'),
          //   subtitle: 'A dedicated form for replying to submitted inquiries.',
          //   primaryLabel: t.t('view_all_responses'),
          //   primaryOutlined: true,
          //   onPrimaryTap: () =>
          //       Navigator.pushNamed(context, AppRoutes.consultationReply),
          // ),

          // const SizedBox(height: 14),
          // DashboardCard(
          //   iconBg: const Color(0xFFE8F5E9),
          //   icon: Icons.account_balance_outlined,
          //   title: 'Consulting Bank',
          //   subtitle:
          //       'Browse through past consultations and guidance documents.',
          //   primaryLabel: 'View Archive',
          //   primaryOutlined: true,
          //   onPrimaryTap: () => onTabChange(1),
          // ),

          // const SizedBox(height: 18),
          // const GuidesScreen(inline: true),
        ],
      ),
    );
  }
}

class _DepartmentCardData {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final String imageAsset;
  final Color cardColor;
  final Color buttonColor;
  final DepartmentType departmentType;

  const _DepartmentCardData({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.imageAsset,
    required this.cardColor,
    required this.buttonColor,
    required this.departmentType,
  });
}

class _DepartmentActionCard extends StatelessWidget {
  final _DepartmentCardData data;
  final VoidCallback onTap;

  const _DepartmentActionCard({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: data.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16.5,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  data.subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    height: 1.35,
                    fontSize: 12.8,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: data.buttonColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      data.buttonLabel,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 74,
            height: 74,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Hero(
              tag: 'department-image-${data.departmentType.name}',
              child: Image.asset(data.imageAsset, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpdateItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final VoidCallback? onTap;

  const _UpdateItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    this.onTap,
  });
}

class _UpdateTile extends StatelessWidget {
  final _UpdateItem item;

  const _UpdateTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: item.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(item.icon, color: item.accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.subtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

// class _FormsTab extends StatelessWidget {
//   const _FormsTab();

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context);

//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(18, 14, 18, 26),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Text(
//             'Consultation Bank',
//             style: Theme.of(context).textTheme.titleLarge?.copyWith(
//               fontWeight: FontWeight.w900,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 12),

//           DashboardCard(
//             iconBg: const Color(0xFFEAF1FF),
//             icon: Icons.assignment_outlined,
//             formId: 'FORMID:CR-2024',
//             title: t.t('consultation_request_form'),
//             subtitle: 'Submit a new consultation request.',
//             primaryLabel: t.t('next'),
//             onPrimaryTap: () =>
//                 Navigator.pushNamed(context, AppRoutes.consultationRequest),
//           ),
//           const SizedBox(height: 14),

//           DashboardCard(
//             iconBg: const Color(0xFFFFF1E6),
//             icon: Icons.chat_bubble_outline,
//             badgeText: '3 New',
//             title: t.t('response_form'),
//             subtitle: 'Reply to pending inquiries.',
//             primaryLabel: t.t('next'),
//             onPrimaryTap: () =>
//                 Navigator.pushNamed(context, AppRoutes.consultationReply),
//           ),
//         ],
//       ),
//     );
//   }
// }
