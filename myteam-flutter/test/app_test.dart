import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myteam_multiplepage_website/app.dart';
import 'package:myteam_multiplepage_website/pages/about/about_page.dart';
import 'package:myteam_multiplepage_website/pages/contact/contact_page.dart';
import 'package:myteam_multiplepage_website/pages/home/home_page.dart';
import 'package:myteam_multiplepage_website/utils/validators.dart';

Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyTeamApp());
  await tester.pumpAndSettle();
}

Future<void> openMenuAndTap(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip('Open menu'));
  await tester.pumpAndSettle();
  await tester.tap(find.descendant(of: find.byType(Drawer), matching: find.text(label)));
  await tester.pumpAndSettle();
}

Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 300, scrollable: find.byType(Scrollable).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home page shows hero, features, testimonials and footer', (tester) async {
    await pumpApp(tester);

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.textContaining('Find the best', findRichText: true), findsOneWidget);
    await scrollTo(tester, find.text('Enhanced Productivity'));
    await scrollTo(tester, find.text('Arthur Clarke'));
    await scrollTo(tester, find.text('Copyright 2020. All Rights Reserved'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('menu navigates between pages without stacking history', (tester) async {
    await pumpApp(tester);

    await openMenuAndTap(tester, 'about');
    expect(find.byType(AboutPage), findsOneWidget);

    await openMenuAndTap(tester, 'contact us');
    expect(find.byType(ContactPage), findsOneWidget);

    await openMenuAndTap(tester, 'about');
    expect(find.byType(AboutPage), findsOneWidget);

    // Back always leads home: About replaced Contact instead of piling on top.
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('"contact us" call to action opens the contact page', (tester) async {
    await pumpApp(tester);
    final cta = find.descendant(of: find.byType(ListView), matching: find.text('contact us'));
    await scrollTo(tester, cta);
    await tester.tap(cta);
    await tester.pumpAndSettle();
    expect(find.byType(ContactPage), findsOneWidget);
  });

  testWidgets('a director card flips to the quote and back', (tester) async {
    await pumpApp(tester);
    await openMenuAndTap(tester, 'about');

    final toggle = find.bySemanticsLabel('Show Nikita Marks’s details');
    await scrollTo(tester, toggle);
    expect(find.text('Founder & CEO'), findsOneWidget);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text('Founder & CEO'), findsNothing);
    expect(find.textContaining('Empowered teams'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Hide Nikita Marks’s details'));
    await tester.pumpAndSettle();
    expect(find.text('Founder & CEO'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('contact form', () {
    Future<void> openForm(WidgetTester tester) async {
      await pumpApp(tester);
      await openMenuAndTap(tester, 'contact us');
      await scrollTo(tester, find.text('submit'));
    }

    Finder field(String label) => find.widgetWithText(TextFormField, label);

    Future<void> submit(WidgetTester tester) async {
      await tester.ensureVisible(find.text('submit'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('submit'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows the required-field errors on an empty submit', (tester) async {
      await openForm(tester);
      await submit(tester);

      // Name, email and message are required; company and title are not.
      expect(find.text(Validators.requiredMessage), findsNWidgets(3));
    });

    testWidgets('rejects a malformed email', (tester) async {
      await openForm(tester);
      await tester.enterText(field('Name'), 'Jane');
      await tester.enterText(field('Email Address'), 'jane@');
      await tester.enterText(field('Message'), 'Hello');
      await submit(tester);

      expect(find.text(Validators.invalidEmailMessage), findsOneWidget);
      expect(find.text(Validators.requiredMessage), findsNothing);
    });

    testWidgets('a valid submit confirms and clears the form', (tester) async {
      await openForm(tester);
      await tester.enterText(field('Name'), 'Jane');
      await tester.enterText(field('Email Address'), 'jane@example.com');
      await tester.enterText(field('Message'), 'Hello');
      await submit(tester);

      expect(find.textContaining('We’ll be in touch'), findsOneWidget);
      expect(find.text('jane@example.com'), findsNothing);
    });
  });
}
