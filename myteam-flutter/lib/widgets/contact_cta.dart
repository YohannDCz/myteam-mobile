import 'package:material_ui/material_ui.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pill_button.dart';
import 'section.dart';

/// "Ready to get started?" band shown above the footer.
class ContactCta extends StatelessWidget {
  const ContactCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      color: AppColors.coral,
      decorations: const [
        Positioned(bottom: 0, left: 0, child: Pattern('assets/background/bg-pattern-home-6-about-5.svg')),
      ],
      child: Column(
        children: [
          Text(
            'Ready to get started?',
            textAlign: TextAlign.center,
            style: AppTextStyles.sectionTitle.copyWith(color: AppColors.deepJungleGreen),
          ),
          const SizedBox(height: 24),
          PillButton(
            label: 'contact us',
            color: AppColors.deepJungleGreen,
            hoverForeground: AppColors.white,
            onPressed: () => Routes.go(context, Routes.contact),
          ),
        ],
      ),
    );
  }
}
