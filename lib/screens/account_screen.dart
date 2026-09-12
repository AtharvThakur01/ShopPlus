import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/shop_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/order_tile.dart';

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
  void dispose() {
    name.dispose();
    email.dispose();
    super.dispose();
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
          ...state.orders.map(
            (order) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: OrderTile(order: order),
            ),
          ),
      ],
    );
  }
}
