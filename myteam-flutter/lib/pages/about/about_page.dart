import 'package:material_ui/material_ui.dart';

import '../../data/content.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/contact_cta.dart';
import '../../widgets/section.dart';
import '../../widgets/site_scaffold.dart';
import 'director_card.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteScaffold(sections: [_Hero(), _Directors(), _Clients(), ContactCta()]);
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return const Section(
      color: AppColors.midnightGreen,
      padding: EdgeInsets.fromLTRB(24, 80, 24, 108),
      decorations: [
        Positioned(bottom: -100, right: -100, child: Pattern('assets/background/bg-pattern-about-1-mobile-nav-1.svg')),
      ],
      child: Column(
        children: [
          Text('About', style: AppTextStyles.heroTitle),
          SizedBox(height: 16),
          Text(
            'We help companies build dynamic teams made up of top global talent. Using our network of passionate '
            'professionals we drive innovation and deliver incredible outcomes. Talented, diverse teams shape the best '
            'products and experiences. We’ll bring those teams to you.',
            textAlign: TextAlign.center,
            style: AppTextStyles.intro,
          ),
        ],
      ),
    );
  }
}

class _Directors extends StatelessWidget {
  const _Directors();

  @override
  Widget build(BuildContext context) {
    return Section(
      color: AppColors.sacramentoGreen,
      padding: const EdgeInsets.fromLTRB(24, 88, 24, 64),
      decorations: const [
        Positioned(left: -100, top: -100, child: Pattern('assets/background/bg-pattern-about-2-contact-1.svg')),
        Positioned(bottom: 0, right: 0, child: Pattern('assets/background/bg-pattern-home-4-about-3.svg')),
      ],
      child: Column(
        children: [
          const Text('Meet the directors', textAlign: TextAlign.center, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 48),
          for (final director in directors) DirectorCard(director),
        ],
      ),
    );
  }
}

class _Clients extends StatelessWidget {
  const _Clients();

  @override
  Widget build(BuildContext context) {
    return Section(
      color: AppColors.deepJungleGreen,
      decorations: const [
        Positioned(top: -100, left: -100, child: Pattern('assets/background/bg-pattern-about-4.svg')),
      ],
      child: Column(
        children: [
          const Text('Some of our clients', textAlign: TextAlign.center, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 64),
          for (final (i, client) in clients.indexed) ...[
            if (i > 0) const SizedBox(height: 58),
            Image.asset(client.asset, width: client.width, semanticLabel: client.name),
          ],
        ],
      ),
    );
  }
}
