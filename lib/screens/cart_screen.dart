import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(appBar: AppBar(title: const Text('Your Cart')),
        body: cart.items.isEmpty
            ? const Center(child: Text('Cart is empty'))
            : ListView.separated(padding: const EdgeInsets.all(12),
            itemCount: cart.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final it = cart.items[i];
              return Card(child: ListTile(leading: CircleAvatar(
                  backgroundImage: NetworkImage(it.product.image)),
                  title: Text(it.product.title, maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  subtitle: Text('\$${it.product.price} x ${it.quantity}'),
                  trailing: SizedBox(width: 110,
                      child: Row(mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(icon: const Icon(Icons.remove),
                                onPressed: () =>
                                    cart.setQty(it.product, it.quantity - 1)),
                            Text('${it.quantity}'),
                            IconButton(icon: const Icon(Icons.add),
                                onPressed: () =>
                                    cart.setQty(it.product, it.quantity + 1))
                          ]))));
            }),
        bottomNavigationBar: cart.items.isEmpty ? null : SafeArea(
            child: Padding(padding: const EdgeInsets.all(12.0),
                child: Column(mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total', style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600)),
                            Text('\$${cart.total.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold))
                          ]),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(onPressed: () =>
                          Navigator.push(
                          context, MaterialPageRoute(
                          builder: (_) => const CheckoutScreen())),
                          icon: const Icon(Icons.payment),
                          label: const Text('Checkout'))
                    ]))));
  }
}