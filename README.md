# ShopPlus

ShopPlus is a polished Flutter shopping demo with a complete end-to-end customer flow: authentication, product discovery, wishlist, cart, checkout, order history, profile editing, local persistence, and light/dark theme switching.

![Catalog screenshot](docs/screenshots/catalog.svg)

## Features

- Sign in, sign up toggle, forgot password feedback, and logout.
- Responsive product catalog with search, categories, product details, ratings, and add-to-cart actions.
- Wishlist with local persistence.
- Cart quantity controls, subtotal, shipping, tax, and checkout summary.
- Order placement and order history.
- Editable profile details saved locally with `SharedPreferences`.
- Light and dark theme support using Material 3.
- State management with `provider`.
- Unit tests for core cart and checkout state behavior.

## Screenshots

| Catalog | Checkout | Account |
| --- | --- | --- |
| ![Catalog](docs/screenshots/catalog.svg) | ![Checkout](docs/screenshots/checkout.svg) | ![Account](docs/screenshots/account.svg) |

## Tech Stack

- Flutter
- Dart
- Provider
- Shared Preferences
- Material 3
- Google Fonts

## Project Structure

```text
lib/
  main.dart                 # App entry, models, state, and screens
test/
  shop_state_test.dart      # Cart and checkout state tests
docs/
  END_TO_END_FLOW.md        # Product and technical flow documentation
  screenshots/              # README screenshots
```

## Run Locally

```bash
flutter pub get
flutter run -d chrome
```

Run tests:

```bash
flutter test
```

## End-to-End Flow

Detailed product and technical flow documentation is available in [docs/END_TO_END_FLOW.md](docs/END_TO_END_FLOW.md).

## Demo Account

The login screen is prefilled for quick demos. You can edit the name and email before signing in.

```text
Name: Atharv Thakur
Email: atharv@example.com
```

## Notes

The product catalog is intentionally seeded inside the app instead of relying on a public API. This keeps the demo reliable during portfolio reviews and interviews.
