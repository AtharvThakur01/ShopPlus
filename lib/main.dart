import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShopPlusApp());
}

const _seedProducts = [
  Product(
    id: 1,
    title: 'Urban Runner Sneakers',
    category: 'Footwear',
    price: 89.99,
    rating: 4.7,
    emoji: '👟',
    color: Color(0xFF2563EB),
    description: 'Breathable everyday sneakers with a cushioned sole and city-ready grip.',
  ),
  Product(
    id: 2,
    title: 'Canvas Utility Tote',
    category: 'Accessories',
    price: 42.50,
    rating: 4.5,
    emoji: '👜',
    color: Color(0xFF16A34A),
    description: 'A durable carryall with laptop space, bottle pocket, and reinforced straps.',
  ),
  Product(
    id: 3,
    title: 'Minimal Desk Lamp',
    category: 'Home',
    price: 64.00,
    rating: 4.8,
    emoji: '💡',
    color: Color(0xFFEAB308),
    description: 'Warm dimmable light with a compact metal body for focused desk work.',
  ),
  Product(
    id: 4,
    title: 'Everyday Denim Jacket',
    category: 'Fashion',
    price: 118.00,
    rating: 4.6,
    emoji: '🧥',
    color: Color(0xFF0F766E),
    description: 'A structured layer with soft lining, generous pockets, and timeless styling.',
  ),
  Product(
    id: 5,
    title: 'Smart Fitness Band',
    category: 'Tech',
    price: 129.99,
    rating: 4.4,
    emoji: '⌚',
    color: Color(0xFF7C3AED),
    description: 'Track activity, sleep, heart rate, and notifications from a slim wrist display.',
  ),
  Product(
    id: 6,
    title: 'Ceramic Coffee Set',
    category: 'Kitchen',
    price: 38.75,
    rating: 4.9,
    emoji: '☕',
    color: Color(0xFFEA580C),
    description: 'Two hand-finished mugs with a matching pour-over dripper for slow mornings.',
  ),
];

class ShopPlusApp extends StatelessWidget {
  const ShopPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ShopState()..load(),
      child: Consumer<ShopState>(
        builder: (context, state, _) {
          final scheme = ColorScheme.fromSeed(
            seedColor: const Color(0xFF2563EB),
            brightness: state.isDarkMode ? Brightness.dark : Brightness.light,
          );

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'ShopPlus',
            themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: _theme(scheme),
            darkTheme: _theme(scheme),
            home: state.isSignedIn ? const StoreShell() : const AuthScreen(),
          );
        },
      ),
    );
  }

  ThemeData _theme(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: GoogleFonts.interTextTheme(),
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: const AppBarTheme(centerTitle: false),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.emoji,
    required this.color,
    required this.description,
  });

  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final String emoji;
  final Color color;
  final String description;
}

class CartLine {
  CartLine({required this.product, this.quantity = 1});

  final Product product;
  int quantity;

  double get total => product.price * quantity;
}

class OrderRecord {
  OrderRecord({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.total,
  });

  final String id;
  final DateTime createdAt;
  final List<CartLine> items;
  final double total;
}

class ShopState extends ChangeNotifier {
  static const _profileKey = 'shopplus_profile';
  static const _themeKey = 'shopplus_dark_mode';
  static const _wishlistKey = 'shopplus_wishlist';

  final products = _seedProducts;
  final cart = <int, CartLine>{};
  final wishlist = <int>{};
  final orders = <OrderRecord>[];

  String name = 'Atharv';
  String email = 'atharv@example.com';
  String query = '';
  bool isDarkMode = false;
  bool isSignedIn = false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode = prefs.getBool(_themeKey) ?? false;
    wishlist.addAll(prefs.getStringList(_wishlistKey)?.map(int.parse) ?? []);
    final profile = prefs.getString(_profileKey);
    if (profile != null) {
      final data = jsonDecode(profile) as Map<String, dynamic>;
      name = data['name'] as String? ?? name;
      email = data['email'] as String? ?? email;
      isSignedIn = data['signedIn'] as bool? ?? false;
    }
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDarkMode);
    await prefs.setStringList(_wishlistKey, wishlist.map((id) => '$id').toList());
    await prefs.setString(
      _profileKey,
      jsonEncode({'name': name, 'email': email, 'signedIn': isSignedIn}),
    );
  }

  List<Product> get filteredProducts {
    if (query.trim().isEmpty) return products;
    final needle = query.toLowerCase();
    return products
        .where((product) =>
            product.title.toLowerCase().contains(needle) ||
            product.category.toLowerCase().contains(needle))
        .toList();
  }

  int get itemCount => cart.values.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => cart.values.fold(0, (sum, line) => sum + line.total);
  double get shipping => subtotal >= 100 || subtotal == 0 ? 0 : 7.99;
  double get tax => subtotal * 0.08;
  double get total => subtotal + shipping + tax;

  void signIn(String nextName, String nextEmail) {
    name = nextName.trim().isEmpty ? 'ShopPlus User' : nextName.trim();
    email = nextEmail.trim().isEmpty ? 'shopper@example.com' : nextEmail.trim();
    isSignedIn = true;
    _save();
    notifyListeners();
  }

  void signOut() {
    isSignedIn = false;
    cart.clear();
    _save();
    notifyListeners();
  }

  void updateProfile(String nextName, String nextEmail) {
    name = nextName.trim();
    email = nextEmail.trim();
    _save();
    notifyListeners();
  }

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    _save();
    notifyListeners();
  }

  void toggleWishlist(Product product) {
    if (!wishlist.add(product.id)) {
      wishlist.remove(product.id);
    }
    _save();
    notifyListeners();
  }

  void addToCart(Product product) {
    cart.update(
      product.id,
      (line) {
        line.quantity++;
        return line;
      },
      ifAbsent: () => CartLine(product: product),
    );
    notifyListeners();
  }

  void removeFromCart(int productId) {
    cart.remove(productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int delta) {
    final line = cart[productId];
    if (line == null) return;
    line.quantity += delta;
    if (line.quantity <= 0) cart.remove(productId);
    notifyListeners();
  }

  void checkout() {
    if (cart.isEmpty) return;
    orders.insert(
      0,
      OrderRecord(
        id: 'SP-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        createdAt: DateTime.now(),
        items: cart.values
            .map((line) => CartLine(product: line.product, quantity: line.quantity))
            .toList(),
        total: total,
      ),
    );
    cart.clear();
    notifyListeners();
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final name = TextEditingController(text: 'Atharv Thakur');
  final email = TextEditingController(text: 'atharv@example.com');
  bool createAccount = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: colors.primaryContainer,
                    child: Text('S+', style: Theme.of(context).textTheme.headlineMedium),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    createAccount ? 'Create your ShopPlus account' : 'Welcome back to ShopPlus',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A complete Flutter shopping flow with catalog, cart, checkout, and saved preferences.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 28),
                  TextField(controller: name, decoration: const InputDecoration(labelText: 'Full name')),
                  const SizedBox(height: 14),
                  TextField(
                    controller: email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email'),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () => context.read<ShopState>().signIn(name.text, email.text),
                    icon: const Icon(Icons.login_rounded),
                    label: Text(createAccount ? 'Create account' : 'Sign in'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => setState(() => createAccount = !createAccount),
                    child: Text(createAccount ? 'I already have an account' : 'New here? Create an account'),
                  ),
                  TextButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Password reset link sent for the demo account.')),
                    ),
                    child: const Text('Forgot password?'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StoreShell extends StatefulWidget {
  const StoreShell({super.key});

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

class ShopDrawer extends StatelessWidget {
  const ShopDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(state.name),
              accountEmail: Text(state.email),
              currentAccountPicture: CircleAvatar(
                child: Text(state.name.isEmpty ? 'S' : state.name[0].toUpperCase()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long_rounded),
              title: Text('${state.orders.length} orders'),
              subtitle: const Text('Track completed checkouts'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite_rounded),
              title: Text('${state.wishlist.length} wishlist items'),
              subtitle: const Text('Saved products'),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout_rounded),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                state.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        _HeroSummary(state: state),
        const SizedBox(height: 18),
        TextField(
          onChanged: state.setQuery,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            hintText: 'Search products or categories',
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: ['All', 'Footwear', 'Accessories', 'Home', 'Fashion', 'Tech', 'Kitchen']
              .map((label) => Chip(label: Text(label)))
              .toList(),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth > 720 ? 3 : constraints.maxWidth > 460 ? 2 : 1;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.filteredProducts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: columns == 1 ? 1.95 : 0.78,
              ),
              itemBuilder: (context, index) => ProductCard(product: state.filteredProducts[index]),
            );
          },
        ),
      ],
    );
  }
}

class _HeroSummary extends StatelessWidget {
  const _HeroSummary({required this.state});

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
                Text('Curated picks for ${state.name.split(' ').first}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(
                  'Browse ${state.products.length} products, save favorites, and complete checkout in one smooth demo.',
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

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final wished = state.wishlist.contains(product.id);
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => showModalBottomSheet(
          context: context,
          showDragHandle: true,
          builder: (_) => ProductDetails(product: product),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: product.color.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(child: Text(product.emoji, style: const TextStyle(fontSize: 48))),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                  IconButton(
                    tooltip: 'Save',
                    onPressed: () => state.toggleWishlist(product),
                    icon: Icon(wished ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                  ),
                ],
              ),
              Text(product.category, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const Spacer(),
                  FilledButton.tonalIcon(
                    onPressed: () => state.addToCart(product),
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                    label: const Text('Add'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final state = context.read<ShopState>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Text(product.emoji, style: const TextStyle(fontSize: 70))),
          const SizedBox(height: 16),
          Text(product.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(product.description),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: Colors.amber),
              Text('${product.rating} rating'),
              const Spacer(),
              Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {
                state.addToCart(product);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: const Text('Add to cart'),
            ),
          ),
        ],
      ),
    );
  }
}

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final items = state.products.where((product) => state.wishlist.contains(product.id)).toList();
    return EmptyAwareList(
      emptyIcon: Icons.favorite_border_rounded,
      emptyTitle: 'No wishlist items yet',
      emptyBody: 'Save products from the catalog to build a shortlist.',
      children: items.map((product) => ProductListTile(product: product)).toList(),
    );
  }
}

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
        ...state.cart.values.map((line) => CartTile(line: line)),
        const SizedBox(height: 16),
        CheckoutSummary(state: state),
      ],
    );
  }
}

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late final TextEditingController name;
  late final TextEditingController email;

  @override
  void initState() {
    super.initState();
    final state = context.read<ShopState>();
    name = TextEditingController(text: state.name);
    email = TextEditingController(text: state.email);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Profile', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
        const SizedBox(height: 12),
        TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => state.updateProfile(name.text, email.text),
          icon: const Icon(Icons.save_rounded),
          label: const Text('Save profile'),
        ),
        const SizedBox(height: 24),
        Text('Orders', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        if (state.orders.isEmpty)
          const EmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'No orders yet',
            body: 'Completed checkouts will appear here.',
            compact: true,
          )
        else
          ...state.orders.map((order) => OrderTile(order: order)),
      ],
    );
  }
}

class ProductListTile extends StatelessWidget {
  const ProductListTile({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundColor: product.color.withOpacity(0.16), child: Text(product.emoji)),
        title: Text(product.title),
        subtitle: Text('\$${product.price.toStringAsFixed(2)} • ${product.category}'),
        trailing: FilledButton.tonal(
          onPressed: () => context.read<ShopState>().addToCart(product),
          child: const Text('Add'),
        ),
      ),
    );
  }
}

class CartTile extends StatelessWidget {
  const CartTile({super.key, required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final state = context.read<ShopState>();
    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundColor: line.product.color.withOpacity(0.16), child: Text(line.product.emoji)),
        title: Text(line.product.title),
        subtitle: Text('\$${line.product.price.toStringAsFixed(2)} each'),
        trailing: SizedBox(
          width: 132,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(onPressed: () => state.updateQuantity(line.product.id, -1), icon: const Icon(Icons.remove_circle_outline)),
              Text('${line.quantity}', style: const TextStyle(fontWeight: FontWeight.w800)),
              IconButton(onPressed: () => state.updateQuantity(line.product.id, 1), icon: const Icon(Icons.add_circle_outline)),
            ],
          ),
        ),
      ),
    );
  }
}

class CheckoutSummary extends StatelessWidget {
  const CheckoutSummary({super.key, required this.state});

  final ShopState state;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            SummaryRow(label: 'Subtotal', value: state.subtotal),
            SummaryRow(label: 'Shipping', value: state.shipping),
            SummaryRow(label: 'Tax', value: state.tax),
            const Divider(height: 26),
            SummaryRow(label: 'Total', value: state.total, strong: true),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  state.checkout();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully.')));
                },
                icon: const Icon(Icons.lock_rounded),
                label: const Text('Place order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SummaryRow extends StatelessWidget {
  const SummaryRow({super.key, required this.label, required this.value, this.strong = false});

  final String label;
  final double value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final style = strong ? Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900) : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label, style: style),
          const Spacer(),
          Text('\$${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.order});

  final OrderRecord order;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.receipt_long_rounded)),
        title: Text(order.id),
        subtitle: Text('${order.items.length} item groups • ${order.createdAt.toLocal().toString().split('.').first}'),
        trailing: Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
    );
  }
}

class EmptyAwareList extends StatelessWidget {
  const EmptyAwareList({
    super.key,
    required this.children,
    required this.emptyIcon,
    required this.emptyTitle,
    required this.emptyBody,
  });

  final List<Widget> children;
  final IconData emptyIcon;
  final String emptyTitle;
  final String emptyBody;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return EmptyState(icon: emptyIcon, title: emptyTitle, body: emptyBody);
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: children.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, index) => children[index],
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.compact = false,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(compact ? 16 : 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: compact ? 42 : 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 14),
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text(body, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
