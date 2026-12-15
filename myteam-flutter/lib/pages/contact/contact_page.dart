import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/content.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/section.dart';
import '../../widgets/site_scaffold.dart';
import 'contact_form.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteScaffold(
      sections: [
        Section(
          color: AppColors.midnightGreen,
          padding: const EdgeInsets.fromLTRB(24, 80, 24, 88),
          decorations: const [
            Positioned(bottom: -100, right: -100, child: Pattern('assets/background/bg-pattern-contact-2.svg')),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Contact', textAlign: TextAlign.center, style: AppTextStyles.heroTitle),
              const SizedBox(height: 16),
              Text(
                'Ask us about',
                textAlign: TextAlign.center,
                style: AppTextStyles.sectionTitle.copyWith(color: AppColors.coral, height: 1.5),
              ),
              const SizedBox(height: 40),
              for (final topic in contactTopics) _Topic(topic),
              const SizedBox(height: 24),
              const ContactForm(),
            ],
          ),
        ),
      ],
    );
  }
}

class _Topic extends StatelessWidget {
  const _Topic(this.topic);

  final Feature topic;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          SizedBox(width: 72, child: ExcludeSemantics(child: SvgPicture.asset(topic.icon))),
          const SizedBox(width: 24),
          Expanded(child: Text(topic.title, style: AppTextStyles.h3)),
        ],
      ),
    );
  }
}
