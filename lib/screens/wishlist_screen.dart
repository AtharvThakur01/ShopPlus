import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/shop_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/product_list_tile.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final items = state.products.where((product) => state.wishlist.contains(product.id)).toList();

    if (items.isEmpty) {
      return const EmptyState(
        icon: Icons.favorite_border_rounded,
        title: 'No wishlist items yet',
        body: 'Save products from the catalog to build a shortlist.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, index) => ProductListTile(product: items[index]),
    );
  }
}
