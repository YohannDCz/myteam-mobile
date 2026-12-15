import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/content.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/contact_cta.dart';
import '../../widgets/section.dart';
import '../../widgets/site_scaffold.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteScaffold(sections: [_Hero(), _Features(), _Testimonials(), ContactCta()]);
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return const Section(
      color: AppColors.midnightGreen,
      padding: EdgeInsets.fromLTRB(24, 80, 24, 200),
      decorations: [
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Center(child: Pattern('assets/background/bg-pattern-home-2.svg')),
        ),
      ],
      child: Column(
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Find the best '),
                TextSpan(
                  text: 'talent',
                  style: TextStyle(color: AppColors.coral),
                ),
              ],
            ),
            textAlign: TextAlign.center,
            style: AppTextStyles.heroTitle,
          ),
          SizedBox(height: 24),
          Text(
            'Finding the right people and building high performing teams can be hard. Most companies aren’t tapping '
            'into the abundance of global talent. We’re about to change that.',
            textAlign: TextAlign.center,
            style: AppTextStyles.intro,
          ),
        ],
      ),
    );
  }
}

class _Features extends StatelessWidget {
  const _Features();

  @override
  Widget build(BuildContext context) {
    return Section(
      color: AppColors.deepJungleGreen,
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 40),
      decorations: const [Positioned(top: 0, right: -100, child: Pattern('assets/background/bg-pattern-home-3.svg'))],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 50, height: 4, color: AppColors.coral),
          const SizedBox(height: 32),
          const Text('Build & manage distributed teams like no one else.', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 48),
          for (final feature in features) _FeatureItem(feature),
        ],
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  const _FeatureItem(this.feature);

  final Feature feature;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 48),
      child: Column(
        children: [
          ExcludeSemantics(child: SvgPicture.asset(feature.icon)),
          const SizedBox(height: 16),
          Text(
            feature.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.h3.copyWith(color: AppColors.coral),
          ),
          const SizedBox(height: 8),
          Text(feature.description, textAlign: TextAlign.center, style: AppTextStyles.body2),
        ],
      ),
    );
  }
}

class _Testimonials extends StatelessWidget {
  const _Testimonials();

  @override
  Widget build(BuildContext context) {
    return Section(
      color: AppColors.sacramentoGreen,
      padding: const EdgeInsets.fromLTRB(24, 140, 24, 140),
      decorations: const [
        Positioned(top: 0, left: 0, child: Pattern('assets/background/bg-pattern-home-4-about-3.svg')),
        Positioned(bottom: 0, right: 0, child: Pattern('assets/background/bg-pattern-home-5.svg')),
      ],
      child: Column(
        children: [
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Delivering real results for top companies. Some of our '),
                TextSpan(
                  text: 'success stories.',
                  style: TextStyle(color: AppColors.rapturesBlue),
                ),
              ],
            ),
            textAlign: TextAlign.center,
            style: AppTextStyles.sectionTitle,
          ),
          for (final testimonial in testimonials) TestimonialCard(testimonial),
        ],
      ),
    );
  }
}

class TestimonialCard extends StatelessWidget {
  const TestimonialCard(this.testimonial, {super.key});

  final TestimonialData testimonial;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 64),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              ExcludeSemantics(child: SvgPicture.asset('assets/icons/icon-quotes.svg')),
              Padding(
                padding: const EdgeInsets.only(top: 28),
                child: Text(testimonial.quote, textAlign: TextAlign.center, style: AppTextStyles.body2),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(testimonial.name, style: AppTextStyles.h3.copyWith(color: AppColors.rapturesBlue)),
          Text(testimonial.role, style: AppTextStyles.role.copyWith(fontSize: 13, height: 1.38)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.rapturesBlue),
            child: CircleAvatar(radius: 30, backgroundImage: AssetImage(testimonial.avatar)),
          ),
        ],
      ),
    );
  }
}
