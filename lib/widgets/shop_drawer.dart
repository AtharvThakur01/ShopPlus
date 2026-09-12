import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/shop_state.dart';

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
