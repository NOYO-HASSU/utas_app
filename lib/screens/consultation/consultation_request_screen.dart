import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:utas_app/core/constants/app_routes.dart';

import '../../core/constants/app_colors.dart';
import '../../models/consultation_request.dart';
import '../../core/utils/app_localizations.dart';
import '../../providers/consultation_provider.dart';
import '../../providers/app_state_provider.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/custom_snackbar.dart';
import '../auth/login_screen.dart';

class ConsultationRequestScreen extends StatefulWidget {
  const ConsultationRequestScreen({super.key});

  @override
  State<ConsultationRequestScreen> createState() =>
      _ConsultationRequestScreenState();
}

class _ConsultationRequestScreenState extends State<ConsultationRequestScreen> {
  final List<String> majorsMock = const [
    'Computer Science',
    'Information Systems',
    'Business Administration',
    'Engineering',
    'Medicine',
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final p = context.watch<ConsultationProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F9FC),
        surfaceTintColor: const Color(0xFFF7F9FC),
        centerTitle: true,
        title: Text(
          t.t('consultation_request_form'),
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // _TopCircleIcon(icon: Icons.school_outlined),
            // const SizedBox(height: 14),
            Text(
              t.t('new_request'),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: AppColors.blue,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Please fill in the details for your academic consultation.',
              style: TextStyle(color: AppColors.textSecondary, height: 1.4),
            ),
            const SizedBox(height: 18),

            _FieldLabel(t.t('name_optional')),
            TextField(
              controller: p.nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                hintText: 'Enter your full name',
              ),
            ),
            const SizedBox(height: 14),

            _FieldLabel(t.t('academic_number')),
            TextField(
              controller: p.academicController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(hintText: 'e.g. 20240012'),
            ),
            const SizedBox(height: 14),

            _FieldLabel(t.t('major')),
            DropdownButtonFormField<String>(
              initialValue: p.major,
              isExpanded: true,
              menuMaxHeight: 260,
              dropdownColor: Colors.white,
              items: majorsMock
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.school_outlined,
                            color: AppColors.blue,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(m),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              selectedItemBuilder: (context) => majorsMock
                  .map(
                    (m) => Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        m,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => p.major = v),
              decoration: InputDecoration(
                hintText: 'Select your major',
                filled: true,
                fillColor: const Color(0xFFF7F9FC),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                prefixIcon: const Icon(
                  Icons.school_rounded,
                  color: AppColors.blue,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                  borderSide: BorderSide(color: AppColors.border),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                  borderSide: BorderSide(color: AppColors.blue, width: 1.6),
                ),
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.blue,
              ),
            ),
            const SizedBox(height: 14),

            _FieldLabel(t.t('consultation_type')),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _ConsultationTypeOption(
                    isSelected: p.type == ConsultationType.career,
                    icon: Icons.work_outline_rounded,
                    title: t.t('career_counseling'),
                    subtitle: 'Plan your career path',
                    onTap: () =>
                        setState(() => p.type = ConsultationType.career),
                  ),
                  const SizedBox(height: 6),
                  _ConsultationTypeOption(
                    isSelected: p.type == ConsultationType.educational,
                    icon: Icons.school_outlined,
                    title: t.t('educational_counseling'),
                    subtitle: 'Academic guidance & support',
                    onTap: () =>
                        setState(() => p.type = ConsultationType.educational),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            PrimaryButton(
              label: t.t('submit_request'),
              onTap: () async {
                // First, check if all fields are filled
                if (!p.validate()) {
                  CustomSnackbar.show(
                    context,
                    message: 'Please fill Academic Number and Major.',
                    type: SnackbarType.warning,
                  );
                  return;
                }

                // Then, check if user is logged in
                final appState = context.read<AppStateProvider>();

                if (!appState.isLoggedIn) {
                  // Show login screen
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );

                  // If user didn't login, return
                  if (result != true) return;
                }

                final request = p.buildRequest();
                CustomSnackbar.show(
                  context,
                  message:
                      'Request submitted successfully for ${request.major}!',
                  type: SnackbarType.success,
                  duration: const Duration(seconds: 2),
                );

                // Navigate to home screen after a brief delay
                Future.delayed(const Duration(milliseconds: 500), () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.dashboard,
                    (route) => false,
                  );
                });
              },
              background: AppColors.orange,
              trailingIcon: Icons.arrow_forward_rounded,
            ),

            const SizedBox(height: 12),
            const Text(
              'By submitting this form, you agree to share your academic profile details with the designated consultant.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class _TopCircleIcon extends StatelessWidget {
//   final IconData icon;
//   const _TopCircleIcon({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         width: 74,
//         height: 74,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: Colors.white,
//           border: Border.all(color: AppColors.border),
//           boxShadow: const [
//             BoxShadow(
//               color: AppColors.shadow,
//               blurRadius: 18,
//               offset: Offset(0, 10),
//             ),
//           ],
//         ),
//         child: Icon(icon, color: AppColors.blue, size: 34),
//       ),
//     );
//   }
// }

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          color: AppColors.blue,
        ),
      ),
    );
  }
}

class _ConsultationTypeOption extends StatelessWidget {
  final bool isSelected;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ConsultationTypeOption({
    required this.isSelected,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.blue : Colors.transparent,
            width: isSelected ? 1.6 : 1,
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.blue.withValues(alpha: 0.12)
                    : const Color(0xFFE8EEF7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.blue : const Color(0xFF6B7A93),
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: isSelected
                          ? AppColors.blue
                          : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? AppColors.blue.withValues(alpha: 0.7)
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: isSelected ? AppColors.blue : const Color(0xFFD1D9E6),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
