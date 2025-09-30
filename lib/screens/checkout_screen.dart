import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/orders_provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(appBar: AppBar(title: const Text('Checkout')),
        body: ListView(padding: const EdgeInsets.all(16),
            children: [
              const Text('Shipping Address',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              const TextField(
                  decoration: InputDecoration(labelText: 'Full name')),
              const SizedBox(height: 8),
              const TextField(
                  decoration: InputDecoration(labelText: 'Address line 1')),
              const SizedBox(height: 8),
              const TextField(decoration: InputDecoration(labelText: 'City')),
              const SizedBox(height: 8),
              const TextField(
                  decoration: InputDecoration(labelText: 'Zip code')),
              const SizedBox(height: 16),
              const Text('Order Summary',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...cart.items.map((it) =>
                  ListTile(contentPadding: EdgeInsets.zero,
                      title: Text(it.product.title, maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      trailing: Text('\$${it.total.toStringAsFixed(2)}'))),
              const Divider(),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                    Text('\$${cart.total.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold))
                  ])
            ]),
        bottomNavigationBar: SafeArea(child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton.icon(
                onPressed: cart.items.isEmpty ? null : () {
                  context.read<OrdersProvider>().placeOrder(
                      cart.items, cart.total);
                  showDialog(context: context,
                      builder: (_) =>
                          AlertDialog(title: const Text('Order placed!'),
                              content: const Text('Thanks for your purchase.'),
                              actions: [TextButton(onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                                cart.clear();
                              }, child: const Text('OK'))
                              ]));
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Place Order')))));
  }
}