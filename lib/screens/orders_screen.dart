import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/orders_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override Widget build(BuildContext context) {
    final orders = context
        .watch<OrdersProvider>()
        .orders;
    return Scaffold(appBar: AppBar(title: const Text('Your Orders')),
        body: orders.isEmpty
            ? const Center(child: Text('No orders placed yet'))
            : ListView.separated(padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final o = orders[i];
              return Card(child: ListTile(title: Text(
                  'Order #${o.id.substring(o.id.length - 6)} • ${o.status}'),
                subtitle: Text('${o.items.length} items • ${o.date.toLocal()}'),
                trailing: Text('\$${o.total.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),));
            }));
  }
}