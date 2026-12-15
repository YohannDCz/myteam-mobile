import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../routes.dart';
import 'footer.dart';
import 'nav_drawer.dart';

/// Common page frame: app bar with logo and menu, navigation drawer, and a
/// scrollable body that always ends with the footer.
class SiteScaffold extends StatelessWidget {
  const SiteScaffold({super.key, required this.sections});

  final List<Widget> sections;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        automaticallyImplyLeading: false,
        titleSpacing: 24,
        title: InkWell(
          onTap: () => Routes.go(context, Routes.home),
          child: Semantics(
            label: 'myteam home',
            button: true,
            child: SvgPicture.asset('assets/logos/logo.svg', height: 24),
          ),
        ),
        actions: [
          Builder(
            builder: (context) => IconButton(
              tooltip: 'Open menu',
              icon: SvgPicture.asset('assets/icons/icon-hamburger.svg'),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      endDrawer: const NavDrawer(),
      body: ListView(children: [...sections, const Footer()]),
    );
  }
}
