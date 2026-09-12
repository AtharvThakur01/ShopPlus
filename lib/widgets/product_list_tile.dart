import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../state/shop_state.dart';

class ProductListTile extends StatelessWidget {
  const ProductListTile({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundColor: product.color.withOpacity(0.16), child: Text(product.emoji)),
        title: Text(product.title),
        subtitle: Text('\$${product.price.toStringAsFixed(2)} - ${product.category}'),
        trailing: FilledButton.tonal(
          onPressed: () => context.read<ShopState>().addToCart(product),
          child: const Text('Add'),
        ),
      ),
    );
  }
}
