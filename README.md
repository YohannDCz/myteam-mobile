# myteam – Flutter

A Flutter version of the [myteam multi-page website](https://www.frontendmentor.io/challenges/myteam-multipage-website-mxlEauvW) challenge from Frontend Mentor: three pages (Home, About, Contact) built for mobile.

## What it does

- Home, About and Contact pages with a shared header, slide-in menu and footer
- Director cards on the About page flip to show the director's quote when the `+` button is tapped
- The contact form checks its fields before sending:
  - Name, Email Address and Message are required ("This field is required")
  - the email must be well formed ("Please use a valid email address")

## Design

Home, About and Contact on each screen size.

<p align="center">
  <img src="docs/screenshots/responsive.jpg" alt="myteam on desktop, tablet and phone" width="100%">
</p>

### Desktop

<p align="center">
  <img src="docs/screenshots/desktop-1.jpg" alt="myteam, desktop: Home" width="32%">
  <img src="docs/screenshots/desktop-2.jpg" alt="myteam, desktop: About" width="32%">
  <img src="docs/screenshots/desktop-3.jpg" alt="myteam, desktop: Contact" width="32%">
</p>

### Tablet

<p align="center">
  <img src="docs/screenshots/tablet-1.jpg" alt="myteam, tablet: Home" width="24%">
  <img src="docs/screenshots/tablet-2.jpg" alt="myteam, tablet: About" width="24%">
  <img src="docs/screenshots/tablet-3.jpg" alt="myteam, tablet: Contact" width="24%">
</p>

### Mobile

<p align="center">
  <img src="docs/screenshots/mobile-1.jpg" alt="myteam, mobile: Home" width="19%">
  <img src="docs/screenshots/mobile-2.jpg" alt="myteam, mobile: About" width="19%">
  <img src="docs/screenshots/mobile-3.jpg" alt="myteam, mobile: Contact" width="19%">
</p>

## Project layout

```
myteam-flutter/
  lib/
    app.dart, routes.dart   app setup and navigation
    theme/                  colours, text styles, Material theme
    data/content.dart       all the page copy and image paths
    utils/validators.dart   contact form rules
    widgets/                shared pieces (page scaffold, menu, footer, sections, buttons)
    pages/                  home, about, contact
  test/                     unit and widget tests
  assets/                   fonts, icons, patterns, avatars, logos
myteam-multi-page-website.fig   the original design file
```

## Run it

Requires Flutter 3.47 or newer (Dart 3.14+).

```bash
cd myteam-flutter
flutter pub get
flutter run            # pick a device, or: flutter run -d chrome
```

## Check it

```bash
flutter analyze
flutter test
```

The same checks run on every push and pull request (`.github/workflows/flutter.yml`).

## Changes – 15 December 2026

A clean-up, debugging and testing pass over the whole project.

**Fixed**
- The app would not build: `pubspec.yaml`, the lockfile and the analyzer settings had been left at the repo root after the Flutter code moved into `myteam-flutter/`. They now live with the app.
- The Android and iOS folders were incomplete (missing `MainActivity`, Xcode project files). All platform folders were regenerated for the current Flutter; the app is now named "myteam" on every platform.
- Director cards did nothing when `+` was tapped, and Aden Allan's card was a hard-coded "open" card. Every card now flips between portrait and quote.
- The contact form accepted any email and showed "Please enter some text". It now follows the brief: Name, Email Address and Message are required, the email must be valid, and Company Name and Title are optional. A valid submit shows a confirmation and clears the form.
- Each menu or footer tap pushed a new page on top of the old ones, so the back button walked through every visit. Navigation now keeps at most home plus the current page.
- The "contact us" button above the footer did nothing, and the logo on the About and Contact pages opened an empty placeholder screen. Both now go where they should.
- Sections used fixed pixel heights, so text could overflow on small screens or with larger system fonts. Sections now size to their content.
- The Livvic font weights were registered wrongly (bold showed as regular in places). Typos fixed: "sucess", "Email Adress".

**Refactored**
- One shared page scaffold (header, menu, footer) replaces three copy-pasted versions.
- Colours and text styles live in `lib/theme/`, and all page copy in `lib/data/content.dart`.
- Removed dead code (an unused duplicate testimonial file, an unused `Fonts` class, the counter-app test) plus 11 unused font files and 3 unused images.

**Upgraded**
- Dart 3 and current Flutter, `flutter_svg` 2, `flutter_lints` 6, and `material_ui` (Material's new home outside the Flutter SDK). Stricter analyzer settings.

**Tested**
- 14 tests: form rules, content and asset checks, and widget tests for every page, the menu, the director cards and the contact form.
- `flutter analyze` is clean, and the web and Linux release builds succeed. Android and iOS builds were not run (they need the Android SDK and Xcode).
- GitHub Actions runs format, analyze and tests on every push and pull request.

**Removed**
- The `myteam-reactnative` folder, which only held the default Expo starter. It is still in git history.

## Author

Yohann Di Crescenzo – [GitHub @YohannDCz](https://github.com/YohannDCz)
