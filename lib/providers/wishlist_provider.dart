import 'package:flutter/foundation.dart';
import '../models/product.dart';

class WishlistProvider extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);

  bool contains(int id) => _items.any((p) => p.id == id);

  void toggle(Product p) {
    final i = _items.indexWhere((e) => e.id == p.id);
    if (i >= 0) {
      _items.removeAt(i);
    } else {
      _items.add(p);
    }
    notifyListeners();
  }
}