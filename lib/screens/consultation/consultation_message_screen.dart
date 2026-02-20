import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:utas_app/core/constants/app_routes.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/app_localizations.dart';
import '../../providers/consultation_provider.dart';
import '../../widgets/custom_snackbar.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/step_app_bar.dart';

class ConsultationMessageScreen extends StatelessWidget {
  const ConsultationMessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final p = context.watch<ConsultationProvider>();

    return Scaffold(
      appBar: const StepAppBar(
        title: 'Message Details',
        step: 3,
        totalSteps: 3,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Enter your Details Below',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkBlue,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: p.subjectController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Subject',
                        hintText: 'Brief subject line',
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusMd),
                          ),
                          borderSide: BorderSide(color: AppColors.orange),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusMd),
                          ),
                          borderSide: BorderSide(
                            color: AppColors.orange,
                            width: 1.6,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: p.messageController,
                      keyboardType: TextInputType.multiline,
                      textInputAction: TextInputAction.newline,
                      minLines: 5,
                      maxLines: 8,
                      decoration: const InputDecoration(
                        labelText: 'Details',
                        hintText: 'Write your message here...',
                        alignLabelWithHint: true,
                        filled: true,
                        fillColor: Colors.transparent,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusMd),
                          ),
                          borderSide: BorderSide(color: AppColors.orange),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusMd),
                          ),
                          borderSide: BorderSide(
                            color: AppColors.orange,
                            width: 1.6,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                label: t.t('submit_request'),
                onTap: () async {
                  if (!p.validate()) {
                    CustomSnackbar.show(
                      context,
                      message:
                          'Please fill Name, Email, Phone, Major, Subject, and Message.',
                      type: SnackbarType.warning,
                    );
                    return;
                  }

                  final request = p.buildRequest();
                  CustomSnackbar.show(
                    context,
                    message:
                        'Request submitted successfully for ${request.major}!',
                    type: SnackbarType.success,
                    duration: const Duration(seconds: 2),
                  );

                  p.clearForm();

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
      ),
    );
  }
}
