import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/wishlist_provider.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadInitial();
    });
  }

  @override Widget build(BuildContext context) {
    final prod = context.watch<ProductProvider>();
    final cart = context.watch<CartProvider>();
    final auth = context.watch<AuthProvider>();
    final wish = context.watch<WishlistProvider>();
    return Scaffold(appBar: AppBar(title: const Text('ShopPlus'),
        actions: [
          IconButton(
              icon: Icon(auth.darkMode ? Icons.dark_mode : Icons.light_mode),
              onPressed: () => context.read<AuthProvider>().toggleTheme()),
          Stack(children: [
            IconButton(icon: const Icon(Icons.shopping_bag_outlined),
                onPressed: () =>
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const CartScreen()))),
            if(cart.count > 0) Positioned(right: 10,
                top: 10,
                child: CircleAvatar(radius: 9,
                    child: Text(
                        '${cart.count}', style: const TextStyle(fontSize: 12))))
          ])
        ]),
        drawer: Drawer(child: SafeArea(child: ListView(padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(accountName: Text('Hello,'),
                  accountEmail: Text('Welcome to ShopPlus'),
                  currentAccountPicture: CircleAvatar(
                      child: Icon(Icons.person))),
              ListTile(leading: const Icon(Icons.person_outline),
                  title: const Text('Profile'),
                  onTap: () =>
                      Navigator.push(context, MaterialPageRoute(
                          builder: (_) => const ProfileScreen()))),
              ListTile(leading: const Icon(Icons.receipt_long),
                  title: const Text('Orders'),
                  onTap: () =>
                      Navigator.push(context, MaterialPageRoute(
                          builder: (_) => const OrdersScreen()))),
              ListTile(leading: const Icon(Icons.favorite_border),
                  title: Text('Wishlist (${wish.items.length})'),
                  onTap: () =>
                      Navigator.push(context, MaterialPageRoute(
                          builder: (_) => const WishlistScreen()))),
              const Divider(),
              ListTile(leading: const Icon(Icons.logout),
                  title: const Text('Logout'),
                  onTap: () async {
                    await context.read<AuthProvider>().logout();
                    Navigator.pop(context);
                  })
            ]))),
        body: Column(children: [
          SizedBox(height: 56,
              child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  scrollDirection: Axis.horizontal,
                  children: [
                    ChoiceChip(label: const Text('All'),
                        selected: prod.selectedCategory == null,
                        onSelected: (_) => prod.selectCategory(null)),
                    const SizedBox(width: 8),
                    ...prod.categories.map((c) =>
                        Padding(padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(label: Text(c),
                                selected: prod.selectedCategory == c,
                                onSelected: (_) => prod.selectCategory(c))))
                  ])),
          Expanded(child: prod.isLoading ? const Center(
              child: CircularProgressIndicator()) : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .68,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12),
              itemCount: prod.products.length,
              itemBuilder: (_, i) => ProductCard(product: prod.products[i])))
        ]));
  }
}