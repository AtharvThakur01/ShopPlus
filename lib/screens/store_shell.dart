import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/shop_state.dart';
import '../widgets/shop_drawer.dart';
import 'account_screen.dart';
import 'cart_screen.dart';
import 'catalog_screen.dart';
import 'wishlist_screen.dart';

class StoreShell extends StatefulWidget {
  const StoreShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<StoreShell> createState() => _StoreShellState();
}

class _StoreShellState extends State<StoreShell> {
  int index = 0;

  final pages = const [
    CatalogScreen(),
    WishlistScreen(),
    CartScreen(),
    AccountScreen(),
  ];

  @override
  void initState() {
    super.initState();
    index = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopPlus'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: state.toggleTheme,
            icon: Icon(state.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
          ),
        ],
      ),
      drawer: const ShopDrawer(),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.storefront_rounded), label: 'Shop'),
          const NavigationDestination(icon: Icon(Icons.favorite_rounded), label: 'Wishlist'),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: state.itemCount > 0,
              label: Text('${state.itemCount}'),
              child: const Icon(Icons.shopping_cart_rounded),
            ),
            label: 'Cart',
          ),
          const NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Account'),
        ],
      ),
    );
  }
}
