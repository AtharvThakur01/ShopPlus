import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/shop_state.dart';
import '../widgets/cart_tile.dart';
import '../widgets/checkout_summary.dart';
import '../widgets/empty_state.dart';
import 'order_success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    if (state.cart.isEmpty) {
      return const EmptyState(
        icon: Icons.shopping_cart_outlined,
        title: 'Your cart is empty',
        body: 'Add a product from the catalog to start checkout.',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Review cart',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 16),
        ...state.cart.values.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: CartTile(line: line),
          ),
        ),
        const SizedBox(height: 10),
        CheckoutSummary(
          state: state,
          onCheckout: () {
            final order = context.read<ShopState>().checkout();
            if (order == null) return;
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => OrderSuccessScreen(order: order)),
            );
          },
        ),
      ],
    );
  }
}
