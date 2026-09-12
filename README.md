# ShopPlus

ShopPlus is a polished Flutter shopping demo with a complete end-to-end mobile customer flow: splash, authentication, product discovery, product details, wishlist, cart, checkout, order confirmation, order history, profile editing, local persistence, and light/dark theme switching.

![Mobile catalog screenshot](docs/screenshots/mobile/catalog.svg)

## Features

- Sign in, sign up toggle, forgot password feedback, and logout.
- Splash screen while local preferences load.
- Responsive product catalog with search, categories, product details, ratings, and add-to-cart actions.
- Wishlist with local persistence.
- Cart quantity controls, subtotal, shipping, tax, and checkout summary.
- Order placement, confirmation screen, and order history.
- Editable profile details saved locally with `SharedPreferences`.
- Light and dark theme support using Material 3.
- State management with `provider`.
- Unit tests for core cart and checkout state behavior.

## Mobile Flow Screenshots

| Splash | Auth | Catalog | Details |
| --- | --- | --- | --- |
| ![Splash](docs/screenshots/mobile/splash.svg) | ![Auth](docs/screenshots/mobile/auth.svg) | ![Catalog](docs/screenshots/mobile/catalog.svg) | ![Details](docs/screenshots/mobile/product-details.svg) |

| Wishlist | Cart | Success | Account |
| --- | --- | --- | --- |
| ![Wishlist](docs/screenshots/mobile/wishlist.svg) | ![Cart](docs/screenshots/mobile/cart.svg) | ![Success](docs/screenshots/mobile/order-success.svg) | ![Account](docs/screenshots/mobile/account.svg) |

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
  main.dart                 # App bootstrap
  app.dart                  # Theme and initial route selection
  data/                     # Seeded catalog data
  models/                   # Product, cart, and order models
  screens/                  # Splash, auth, catalog, wishlist, cart, success, account
  state/                    # Provider-backed ShopState
  widgets/                  # Reusable UI components
test/
  shop_state_test.dart      # Cart and checkout state tests
docs/
  END_TO_END_FLOW.md        # Product and technical flow documentation
  screenshots/mobile/       # Mobile portrait flow screenshots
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
