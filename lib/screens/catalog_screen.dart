import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/product_catalog.dart';
import '../state/shop_state.dart';
import '../widgets/product_card.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        _CatalogHero(state: state),
        const SizedBox(height: 18),
        TextField(
          onChanged: state.setQuery,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            hintText: 'Search products or categories',
          ),
        ),
        const SizedBox(height: 18),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: productCategories.map((category) {
              final selected = state.selectedCategory == category;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ChoiceChip(
                  selected: selected,
                  label: Text(category),
                  onSelected: (_) => state.setCategory(category),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 18),
        ...state.filteredProducts.map(
          (product) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: ProductCard(product: product),
          ),
        ),
      ],
    );
  }
}

class _CatalogHero extends StatelessWidget {
  const _CatalogHero({required this.state});

  final ShopState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Curated picks for ${state.name.split(' ').first}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  'Browse ${state.products.length} products, save favorites, and complete checkout.',
                  style: TextStyle(color: colors.onPrimaryContainer.withOpacity(0.72)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text('🛍️', style: Theme.of(context).textTheme.displayMedium),
        ],
      ),
    );
  }
}
