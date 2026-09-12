import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_line.dart';
import '../state/shop_state.dart';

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
              Text('${line.quantity}', style: const TextStyle(fontWeight: FontWeight.w900)),
              IconButton(onPressed: () => state.updateQuantity(line.product.id, 1), icon: const Icon(Icons.add_circle_outline)),
            ],
          ),
        ),
      ),
    );
  }
}
