import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final wish = context.watch<WishlistProvider>();
    final cs = Theme
        .of(context)
        .colorScheme;
    final isFav = wish.contains(product.id);
    return Scaffold(appBar: AppBar(title: Text(
        product.title, maxLines: 1, overflow: TextOverflow.ellipsis)),
        body: ListView(padding: const EdgeInsets.all(16),
            children: [
              Hero(tag: 'p_${product.id}',
                  child: AspectRatio(aspectRatio: 1,
                      child: Container(decoration: BoxDecoration(
                          color: cs.surfaceVariant,
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                              image: NetworkImage(product.image),
                              fit: BoxFit.contain))))),
              const SizedBox(height: 16),
              Text(product.title, style: Theme
                  .of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('\$${product.price}', style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: cs.primary, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Text(product.description)
            ]),
        bottomNavigationBar: SafeArea(child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
                children: [
                  Expanded(child: OutlinedButton.icon(onPressed: () {
                    context.read<WishlistProvider>().toggle(product);
                  },
                      icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border),
                      label: Text(isFav ? 'Wishlisted' : 'Wishlist'))),
                  const SizedBox(width: 8),
                  Expanded(child: ElevatedButton.icon(onPressed: () {
                    cart.add(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to cart')));
                  },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Add to Cart')))
                ])))
    );
  }
}