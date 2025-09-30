import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  double get total => _items.fold(0.0, (p, e) => p + e.total);

  int get count => _items.fold(0, (p, e) => p + e.quantity);

  void add(Product p) {
    final i = _items.indexWhere((e) => e.product.id == p.id);
    if (i >= 0) {
      _items[i].quantity += 1;
    } else {
      _items.add(CartItem(product: p));
    }
    notifyListeners();
  }

  void remove(Product p) {
    _items.removeWhere((e) => e.product.id == p.id);
    notifyListeners();
  }

  void setQty(Product p, int q) {
    final i = _items.indexWhere((e) => e.product.id == p.id);
    if (i >= 0) {
      if (q <= 0) {
        _items.removeAt(i);
      } else {
        _items[i].quantity = q;
      }
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}