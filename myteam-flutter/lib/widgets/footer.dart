import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/content.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'section.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  static final _faded = AppTextStyles.body2.copyWith(color: AppColors.faded);

  @override
  Widget build(BuildContext context) {
    return Section(
      color: AppColors.darkJungleGreen,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          Semantics(label: 'myteam', child: SvgPicture.asset('assets/logos/logo.svg', width: 96)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _FooterLink(label: 'home', onTap: () => Routes.go(context, Routes.home)),
              const SizedBox(width: 24),
              _FooterLink(label: 'about', onTap: () => Routes.go(context, Routes.about)),
            ],
          ),
          const SizedBox(height: 24),
          Text(companyAddress, textAlign: TextAlign.center, style: _faded),
          const SizedBox(height: 40),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              _SocialIcon(asset: 'assets/icons/icon-facebook.svg', label: 'Facebook'),
              _SocialIcon(asset: 'assets/icons/icon-pinterest.svg', label: 'Pinterest'),
              _SocialIcon(asset: 'assets/icons/icon-twitter.svg', label: 'Twitter'),
            ],
          ),
          const SizedBox(height: 16),
          Text('Copyright 2020. All Rights Reserved', textAlign: TextAlign.center, style: _faded),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Text(label, style: AppTextStyles.body2),
  );
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.asset, required this.label});

  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(label: label, child: SvgPicture.asset(asset));
}
