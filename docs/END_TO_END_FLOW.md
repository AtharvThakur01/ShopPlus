# ShopPlus End-to-End Flow

ShopPlus is a self-contained Flutter shopping demo. It is designed for portfolio review, interviews, and quick local demos without requiring API keys or a backend service.

## User Journey

1. Open the app and sign in with the demo profile.
2. Browse the product catalog from the Shop tab.
3. Search by product name or category.
4. Open a product details sheet to review description, rating, and price.
5. Add products to the cart.
6. Save favorite products to the wishlist.
7. Review cart quantities and pricing.
8. Place an order.
9. Confirm the completed order on the Account screen.
10. Update profile details and switch between light and dark theme.

## Technical Flow

1. `main()` starts `ShopPlusApp`.
2. `ShopState.load()` restores theme, profile, and wishlist from `SharedPreferences`.
3. `ChangeNotifierProvider` exposes `ShopState` to all screens.
4. `AuthScreen` toggles the user into a signed-in state.
5. `StoreShell` hosts the drawer, app bar, bottom navigation, and four main screens.
6. `CatalogScreen` reads seeded product data and supports search.
7. `ProductCard` handles wishlist toggles and add-to-cart actions.
8. `CartScreen` updates quantities and calculates subtotal, shipping, tax, and total.
9. `checkout()` snapshots cart lines into an `OrderRecord` and clears the cart.
10. `AccountScreen` shows editable profile data and order history.

## Data Model

- `Product`: catalog item with name, category, price, rating, visual color, emoji, and description.
- `CartLine`: product plus quantity.
- `OrderRecord`: immutable checkout summary with order id, timestamp, copied cart lines, and total.
- `ShopState`: app state for authentication, products, cart, wishlist, orders, profile, search, and theme.

## Local Persistence

The app stores lightweight demo preferences with `SharedPreferences`:

- signed-in user profile
- dark mode preference
- wishlist product ids

Cart and orders are intentionally session-only so each demo can be reset easily.

## Test Coverage

The included widget-independent state tests cover:

- adding an item to the cart
- cart pricing behavior
- checkout order creation
- cart clearing after checkout
