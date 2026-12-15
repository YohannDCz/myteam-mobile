import 'package:material_ui/material_ui.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pill_button.dart';
import 'section.dart';

/// Mobile navigation menu, opened from the app bar.
class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key});

  void _go(BuildContext context, String route) {
    Navigator.of(context).pop(); // close the drawer first
    Routes.go(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 255,
      backgroundColor: AppColors.drawerGreen,
      shape: const RoundedRectangleBorder(),
      child: Stack(
        children: [
          const Positioned(
            bottom: 0,
            right: -100,
            child: Pattern('assets/background/bg-pattern-about-1-mobile-nav-1.svg'),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(48, 48, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _NavLink(label: 'home', onTap: () => _go(context, Routes.home)),
                  const SizedBox(height: 24),
                  _NavLink(label: 'about', onTap: () => _go(context, Routes.about)),
                  const SizedBox(height: 36),
                  PillButton(label: 'contact us', onPressed: () => _go(context, Routes.contact)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      hoverColor: Colors.transparent,
      child: Text(label, style: AppTextStyles.body1),
    );
  }
}
