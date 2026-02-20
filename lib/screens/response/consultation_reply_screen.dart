import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/app_localizations.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/custom_snackbar.dart';

class ConsultationReplyScreen extends StatefulWidget {
  const ConsultationReplyScreen({super.key});

  @override
  State<ConsultationReplyScreen> createState() =>
      _ConsultationReplyScreenState();
}

class _ConsultationReplyScreenState extends State<ConsultationReplyScreen> {
  final TextEditingController _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F9FC),
        surfaceTintColor: const Color(0xFFF7F9FC),
        title: const Text(
          'Consultation Reply',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MockRequestCard(),
            const SizedBox(height: 18),

            Text(
              t.t('your_response'),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _reply,
                    maxLines: 8,
                    decoration: const InputDecoration(
                      hintText: 'Type your reply here...',
                      border: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.attach_file, color: AppColors.textSecondary),
                      const SizedBox(width: 10),
                      Icon(
                        Icons.format_list_bulleted,
                        color: AppColors.textSecondary,
                      ),
                      const Spacer(),
                      const Text(
                        'Auto-saving...',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            PrimaryButton(
              label: t.t('send_response'),
              onTap: () {
                if (_reply.text.trim().isEmpty) {
                  CustomSnackbar.show(
                    context,
                    message: 'Please type a message before sending.',
                    type: SnackbarType.warning,
                  );
                } else {
                  CustomSnackbar.show(
                    context,
                    message: 'Response sent successfully!',
                    type: SnackbarType.success,
                  );
                  // Clear the text field
                  _reply.clear();
                }
              },
              background: AppColors.darkBlue,
              leadingIcon: Icons.send_rounded,
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                t.t('save_as_draft'),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MockRequestCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.orange,
            child: const Text(
              'SA',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Sami Al-Balushi',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1E6),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'URGENT',
                        style: TextStyle(
                          color: AppColors.orange,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                const Text(
                  'Student ID: 20210459 • Today, 10:24 AM',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F9FC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Text(
                    'Subject: Academic Advising Request\n\n'
                    'Greetings, I am writing to inquire about the requirements for transferring to the Computer Science department. '
                    'Could you please provide a list of necessary documents and the GPA threshold?',
                    style: TextStyle(
                      height: 1.35,
                      color: AppColors.textPrimary,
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
