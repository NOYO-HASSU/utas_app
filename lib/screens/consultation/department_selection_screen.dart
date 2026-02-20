import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../models/consultation_request.dart';
import '../../providers/consultation_provider.dart';
import '../../widgets/step_app_bar.dart';

class DepartmentSelectionScreen extends StatefulWidget {
  final DepartmentType? initialDepartment;

  const DepartmentSelectionScreen({super.key, this.initialDepartment});

  @override
  State<DepartmentSelectionScreen> createState() =>
      _DepartmentSelectionScreenState();
}

class _DepartmentSelectionScreenState extends State<DepartmentSelectionScreen> {
  late DepartmentType _selectedDepartment;

  @override
  void initState() {
    super.initState();
    _selectedDepartment =
        widget.initialDepartment ?? DepartmentType.careerGuidance;
  }

  _DepartmentInfo _infoFor(DepartmentType type) {
    switch (type) {
      case DepartmentType.careerGuidance:
        return const _DepartmentInfo(
          title: 'Career Guidance',
          subtitle: 'Advising and resources for your career pathway.',
          description:
              'Meet with counselors to align your skills, goals, and future opportunities.',
          imageAsset: 'assets/images/career-guidance.png',
          accent: Color(0xFF3B82F6),
        );
      case DepartmentType.graduateFollowUp:
        return const _DepartmentInfo(
          title: 'Graduate Follow-up',
          subtitle: 'Stay connected with alumni updates and support.',
          description:
              'Track your achievements and keep your alumni profile up to date.',
          imageAsset: 'assets/images/graduate-follow-up.png',
          accent: Color(0xFF2563EB),
        );
      case DepartmentType.jobTraining:
        return const _DepartmentInfo(
          title: 'Job Training',
          subtitle: 'Practical training programs to boost employability.',
          description:
              'Register for workshops that prepare you for real-world roles.',
          imageAsset: 'assets/images/job-training.png',
          accent: Color(0xFF16A34A),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.read<ConsultationProvider>();
    final info = _infoFor(_selectedDepartment);

    return Scaffold(
      appBar: const StepAppBar(
        title: 'Department Selection',
        step: 1,
        totalSteps: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Text(
            //   'Selected Department',
            //   style: TextStyle(
            //     fontSize: 22,
            //     fontWeight: FontWeight.w900,
            //     color: AppColors.blue,
            //   ),
            // ),
            // const SizedBox(height: 6),
            // const Text(
            //   'Review the details before continuing to the request form.',
            //   style: TextStyle(color: AppColors.textSecondary, height: 1.4),
            // ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 18,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Hero(
                        tag: 'department-image-${_selectedDepartment.name}',
                        child: Image.asset(info.imageAsset, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          info.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          info.subtitle,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: info.accent.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: info.accent.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: info.accent,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  info.description,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    height: 1.4,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  p.departmentType = _selectedDepartment;
                  Navigator.pushNamed(context, AppRoutes.consultationRequest);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: info.accent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      info.title,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DepartmentInfo {
  final String title;
  final String subtitle;
  final String description;
  final String imageAsset;
  final Color accent;

  const _DepartmentInfo({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageAsset,
    required this.accent,
  });
}
