import 'package:flutter/widgets.dart';

/// Named routes of the app.
abstract final class Routes {
  static const home = '/';
  static const about = '/about';
  static const contact = '/contact';

  /// Opens [route] while keeping the history at most one page deep, so
  /// moving between pages never piles up an endless navigation stack.
  static void go(BuildContext context, String route) {
    final navigator = Navigator.of(context);
    final current = ModalRoute.of(context)?.settings.name;
    if (current == route) return;
    if (route == home) {
      navigator.popUntil((r) => r.isFirst);
    } else {
      navigator.pushNamedAndRemoveUntil(route, (r) => r.isFirst);
    }
  }
}
