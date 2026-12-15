# myteam – Flutter

A Flutter version of the [myteam multi-page website](https://www.frontendmentor.io/challenges/myteam-multipage-website-mxlEauvW) challenge from Frontend Mentor: three pages (Home, About, Contact) built for mobile.

## What it does

- Home, About and Contact pages with a shared header, slide-in menu and footer
- Director cards on the About page flip to show the director's quote when the `+` button is tapped
- The contact form checks its fields before sending:
  - Name, Email Address and Message are required ("This field is required")
  - the email must be well formed ("Please use a valid email address")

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

## Author

Yohann Di Crescenzo – [GitHub @YohannDCz](https://github.com/YohannDCz)
