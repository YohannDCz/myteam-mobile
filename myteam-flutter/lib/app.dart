import 'package:material_ui/material_ui.dart';

import 'pages/about/about_page.dart';
import 'pages/contact/contact_page.dart';
import 'pages/home/home_page.dart';
import 'routes.dart';
import 'theme/app_theme.dart';

class MyTeamApp extends StatelessWidget {
  const MyTeamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'myteam',
      theme: AppTheme.light,
      initialRoute: Routes.home,
      routes: {
        Routes.home: (_) => const HomePage(),
        Routes.about: (_) => const AboutPage(),
        Routes.contact: (_) => const ContactPage(),
      },
    );
  }
}
