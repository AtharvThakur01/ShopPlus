import 'package:flutter_test/flutter_test.dart';
import 'package:shopping_cart_plus/state/shop_state.dart';

void main() {
  test('cart total includes subtotal, shipping, and tax', () {
    final state = ShopState();

    state.addToCart(state.products.first);

    expect(state.itemCount, 1);
    expect(state.subtotal, state.products.first.price);
    expect(state.total, greaterThan(state.subtotal));
  });

  test('checkout creates an order and clears cart', () {
    final state = ShopState();

    state.addToCart(state.products.first);
    final order = state.checkout();

    expect(order, isNotNull);
    expect(state.orders, hasLength(1));
    expect(state.cart, isEmpty);
  });
}
