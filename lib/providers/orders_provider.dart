import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrdersProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  void placeOrder(List<CartItem> items, double total) {
    _orders.insert(0, Order(id: DateTime
        .now()
        .millisecondsSinceEpoch
        .toString(),
        items: items.map((e) =>
            CartItem(product: e.product, quantity: e.quantity)).toList(),
        total: total,
        status: 'Placed',
        date: DateTime.now()));
    notifyListeners();
  }
}