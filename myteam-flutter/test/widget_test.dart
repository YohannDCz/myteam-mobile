// Widget smoke tests for the myteam multi-page website app.
//
// This app is a mostly-static marketing site with three pages (Home, About,
// Contact) reachable through an end-drawer navigation menu, a footer, and a
// couple of CTA buttons. These tests verify the app boots, each page's key
// sections render, and the primary navigation paths (hamburger menu, footer
// links, logo, and CTA buttons) actually take the user to the right page --
// covering, among other things, regressions for two real navigation bugs
// found in this codebase: the About/Contact page logos used to route to a
// blank Placeholder instead of Home, and the "contact us" CTA on the
// Contactus section had no tap handler at all.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myteam_multiplepage_website/main.dart';
import 'package:myteam_multiplepage_website/home/home.dart';
import 'package:myteam_multiplepage_website/home/jumbtron.dart';
import 'package:myteam_multiplepage_website/home/reinsurance.dart';
import 'package:myteam_multiplepage_website/home/testimonial.dart';
import 'package:myteam_multiplepage_website/about/about.dart';
import 'package:myteam_multiplepage_website/about/jumbotron.dart' as about_jumbotron;
import 'package:myteam_multiplepage_website/about/directors.dart';
import 'package:myteam_multiplepage_website/about/clients.dart';
import 'package:myteam_multiplepage_website/contact/contact.dart';
import 'package:myteam_multiplepage_website/contact/contact_form.dart';
import 'package:myteam_multiplepage_website/shared/contactus.dart';
import 'package:myteam_multiplepage_website/shared/footer.dart';

/// This app lays every section of a page out at a fixed pixel height inside
/// a single scrolling ListView. The default 800x600 test surface only
/// covers the first section, so anything further down the page is never
/// built (Flutter's Sliver-backed ListView only builds what's within the
/// viewport + cache extent) and finders for it report zero matches even
/// though the widget is "real". Growing the test surface to comfortably fit
/// a whole page lets these smoke tests assert on every section without
/// having to drive manual scroll gestures.
Future<void> pumpTall(WidgetTester tester, Widget widget) async {
  tester.view.physicalSize = const Size(1200, 9000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(widget);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('App boots on the Home page and renders all its sections', (WidgetTester tester) async {
    await pumpTall(tester, const MyApp());

    expect(find.byType(Home), findsOneWidget);
    expect(find.byType(Jumbotron), findsOneWidget);
    expect(find.byType(Reinsurance), findsOneWidget);
    expect(find.byType(Testimonial), findsOneWidget);
    expect(find.byType(Contactus), findsOneWidget);
    expect(find.byType(Footer1), findsOneWidget);
  });

  testWidgets('The About page renders all its sections', (WidgetTester tester) async {
    await pumpTall(tester, const MaterialApp(home: About()));

    expect(find.byType(about_jumbotron.Jumbotron), findsOneWidget);
    expect(find.byType(Directors), findsOneWidget);
    expect(find.byType(Clients), findsOneWidget);
    expect(find.byType(Contactus), findsOneWidget);
    expect(find.byType(Footer1), findsOneWidget);
  });

  testWidgets('The Contact page renders its form and footer', (WidgetTester tester) async {
    await pumpTall(tester, const MaterialApp(home: Contact()));

    expect(find.byType(ContactForm), findsOneWidget);
    expect(find.byType(Footer1), findsOneWidget);
  });

  testWidgets('Hamburger menu opens the end drawer and navigates to the About page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();

    expect(find.text('about'), findsOneWidget);
    await tester.tap(find.text('about'));
    await tester.pumpAndSettle();

    expect(find.byType(About), findsOneWidget);
  });

  testWidgets('Hamburger menu opens the end drawer and navigates to the Contact page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();

    expect(find.text('contact us'), findsOneWidget);
    await tester.tap(find.text('contact us'));
    await tester.pumpAndSettle();

    expect(find.byType(Contact), findsOneWidget);
  });

  testWidgets('Tapping the logo on the About page navigates back Home, not to a blank Placeholder', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: About()));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('My App Logo'));
    await tester.pumpAndSettle();

    expect(find.byType(Home), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
  });

  testWidgets('Tapping the logo on the Contact page navigates back Home, not to a blank Placeholder', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Contact()));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('My App Logo'));
    await tester.pumpAndSettle();

    expect(find.byType(Home), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
  });

  testWidgets('The "contact us" CTA button on the Home page navigates to the Contact page', (WidgetTester tester) async {
    await pumpTall(tester, const MaterialApp(home: Home()));

    expect(find.text('contact us'), findsOneWidget);
    await tester.tap(find.text('contact us'));
    await tester.pumpAndSettle();

    expect(find.byType(Contact), findsOneWidget);
  });

  testWidgets('The footer "about" link on the Home page navigates to the About page', (WidgetTester tester) async {
    await pumpTall(tester, const MaterialApp(home: Home()));

    expect(find.text('about'), findsOneWidget);
    await tester.tap(find.text('about'));
    await tester.pumpAndSettle();

    expect(find.byType(About), findsOneWidget);
  });
}
