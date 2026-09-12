import 'package:flutter/material.dart';

import '../models/order_record.dart';

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.order});

  final OrderRecord order;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.receipt_long_rounded)),
        title: Text(order.id),
        subtitle: Text('${order.items.length} item groups - ${order.createdAt.toLocal().toString().split('.').first}'),
        trailing: Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w900)),
      ),
    );
  }
}
