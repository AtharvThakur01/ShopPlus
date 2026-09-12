# ShopPlus End-to-End Flow

ShopPlus is a self-contained Flutter shopping demo built for mobile portfolio review. It does not need API keys, Firebase, or a backend service, so reviewers can run the full flow locally.

## Screen-by-Screen Journey

| Step | Screen | File | User Action | Result |
| --- | --- | --- | --- | --- |
| 1 | Splash | `lib/screens/splash_screen.dart` | App opens | Local profile, wishlist, and theme preference load from `SharedPreferences`. |
| 2 | Auth | `lib/screens/auth_screen.dart` | User signs in, creates account, or taps forgot password | App moves into the authenticated store shell. |
| 3 | Catalog | `lib/screens/catalog_screen.dart` | User searches, filters categories, taps a product, saves wishlist, or adds to cart | Product list updates and cart/wishlist state changes instantly. |
| 4 | Product Details | `lib/widgets/product_details_sheet.dart` | User reviews description, rating, and price | User adds selected product to the cart from a bottom sheet. |
| 5 | Wishlist | `lib/screens/wishlist_screen.dart` | User opens saved products | Saved products can be added directly to cart. |
| 6 | Cart | `lib/screens/cart_screen.dart` | User changes quantity and reviews checkout summary | Subtotal, shipping, tax, and total update from central state. |
| 7 | Order Success | `lib/screens/order_success_screen.dart` | User places order | Cart is copied into an order record, cart clears, confirmation screen opens. |
| 8 | Account | `lib/screens/account_screen.dart` | User edits profile and views orders | Profile is persisted and completed orders are visible. |
| 9 | Drawer | `lib/widgets/shop_drawer.dart` | User checks summary or logs out | Drawer shows profile, order count, wishlist count, and logout. |

## Mobile Flow Screenshots

| Splash | Auth | Catalog | Details |
| --- | --- | --- | --- |
| ![Splash](screenshots/mobile/splash.svg) | ![Auth](screenshots/mobile/auth.svg) | ![Catalog](screenshots/mobile/catalog.svg) | ![Details](screenshots/mobile/product-details.svg) |

| Wishlist | Cart | Success | Account |
| --- | --- | --- | --- |
| ![Wishlist](screenshots/mobile/wishlist.svg) | ![Cart](screenshots/mobile/cart.svg) | ![Success](screenshots/mobile/order-success.svg) | ![Account](screenshots/mobile/account.svg) |

## Technical Architecture

1. `lib/main.dart` starts Flutter and provides `ShopState`.
2. `lib/app.dart` applies Material 3 theming and decides whether to show splash, auth, or store.
3. `lib/state/shop_state.dart` owns app state: auth, profile, products, search, category, wishlist, cart, orders, pricing, and theme.
4. `lib/data/product_catalog.dart` contains the seeded product data and category list.
5. `lib/models/` contains small domain models: `Product`, `CartLine`, and `OrderRecord`.
6. `lib/screens/` contains route-level screens.
7. `lib/widgets/` contains reusable UI pieces used by those screens.

## State Flow

1. App starts and calls `ShopState.load()`.
2. `load()` restores saved profile, theme mode, and wishlist ids.
3. Sign in calls `signIn()` and saves the signed-in profile.
4. Search calls `setQuery()` and category chips call `setCategory()`.
5. Product cards call `toggleWishlist()` or `addToCart()`.
6. Cart quantity buttons call `updateQuantity()`.
7. Checkout calls `checkout()`, creates an `OrderRecord`, clears the cart, and opens the success screen.
8. Account profile changes call `updateProfile()`.
9. Theme button calls `toggleTheme()`.
10. Logout calls `signOut()` and clears the active cart.

## Data Model

- `Product`: catalog item with id, title, category, price, rating, emoji, color, and description.
- `CartLine`: a product plus quantity and total calculation.
- `OrderRecord`: immutable order snapshot with id, timestamp, purchased lines, and final total.
- `ShopState`: central `ChangeNotifier` used by Provider.

## Persistence

Saved with `SharedPreferences`:

- signed-in user profile
- dark mode preference
- wishlist product ids

Session-only by design:

- active cart
- order list

Keeping cart and orders session-only makes local demos easy to reset while still showing the complete checkout flow.

## Test Coverage

`test/shop_state_test.dart` verifies:

- adding an item to cart
- pricing behavior
- checkout order creation
- cart clearing after checkout
