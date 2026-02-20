import 'package:flutter/material.dart';
import 'package:utas_app/widgets/gradient_scaffold.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/app_localizations.dart';
import '../../widgets/guide_tile.dart';

class GuidesScreen extends StatelessWidget {
  final bool inline; // if true, show as section inside Home page
  const GuidesScreen({super.key, this.inline = false});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    final guides = const [
      ('Circulars', 'Updated 2 days ago', Icons.campaign_outlined),
      ('Guides', 'Essential reading', Icons.menu_book_rounded),
      ('References', 'Everything you need', Icons.library_books_outlined),
      (
        'Consulting Bank',
        'Archiving Consulting',
        Icons.account_balance_outlined,
      ),
    ];

    final header = Row(
      children: [
        Text(
          t.t('guides_announcements'),
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: AppColors.textSecondary,
            letterSpacing: 1.4,
          ),
        ),
        // const Spacer(),
        // Text(
        //   t.t('see_all'),
        //   style: const TextStyle(
        //     fontWeight: FontWeight.w800,
        //     color: AppColors.blue,
        //   ),
        // )
      ],
    );

    final grid = GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: guides.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.05,
      ),
      itemBuilder: (context, i) {
        final (title, sub, icon) = guides[i];
        VoidCallback? onTap;

        if (title == 'Consulting Bank') {
          onTap = () => Navigator.pushNamed(context, AppRoutes.consultingBank);
        }
        // Add other navigation logic as needed for other tiles

        return GuideTile(title: title, subtitle: sub, icon: icon, onTap: onTap);
      },
    );

    if (inline) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [header, const SizedBox(height: 14), grid],
      );
    }

    // standalone screen (optional for later)
    return GradientScaffold(
      appBar: AppBar(
        title: Text(
          t.t('guides_announcements'),
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: grid,
      ),
    );
  }
}
