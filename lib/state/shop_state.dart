import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/product_catalog.dart';
import '../models/cart_line.dart';
import '../models/order_record.dart';
import '../models/product.dart';

class ShopState extends ChangeNotifier {
  static const _profileKey = 'shopplus_profile';
  static const _themeKey = 'shopplus_dark_mode';
  static const _wishlistKey = 'shopplus_wishlist';

  final products = seedProducts;
  final cart = <int, CartLine>{};
  final wishlist = <int>{};
  final orders = <OrderRecord>[];

  String name = 'Atharv Thakur';
  String email = 'atharv@example.com';
  String query = '';
  String selectedCategory = 'All';
  bool isReady = false;
  bool isDarkMode = false;
  bool isSignedIn = false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode = prefs.getBool(_themeKey) ?? false;
    wishlist.addAll(prefs.getStringList(_wishlistKey)?.map(int.parse) ?? []);

    final profile = prefs.getString(_profileKey);
    if (profile != null) {
      final data = jsonDecode(profile) as Map<String, dynamic>;
      name = data['name'] as String? ?? name;
      email = data['email'] as String? ?? email;
      isSignedIn = data['signedIn'] as bool? ?? false;
    }

    isReady = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDarkMode);
    await prefs.setStringList(_wishlistKey, wishlist.map((id) => '$id').toList());
    await prefs.setString(
      _profileKey,
      jsonEncode({'name': name, 'email': email, 'signedIn': isSignedIn}),
    );
  }

  List<Product> get filteredProducts {
    final needle = query.trim().toLowerCase();
    return products.where((product) {
      final matchesCategory = selectedCategory == 'All' || product.category == selectedCategory;
      final matchesSearch = needle.isEmpty ||
          product.title.toLowerCase().contains(needle) ||
          product.category.toLowerCase().contains(needle);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  int get itemCount => cart.values.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => cart.values.fold(0, (sum, line) => sum + line.total);
  double get shipping => subtotal >= 100 || subtotal == 0 ? 0 : 7.99;
  double get tax => subtotal * 0.08;
  double get total => subtotal + shipping + tax;

  void signIn(String nextName, String nextEmail) {
    name = nextName.trim().isEmpty ? 'ShopPlus User' : nextName.trim();
    email = nextEmail.trim().isEmpty ? 'shopper@example.com' : nextEmail.trim();
    isSignedIn = true;
    _save();
    notifyListeners();
  }

  void signOut() {
    isSignedIn = false;
    cart.clear();
    _save();
    notifyListeners();
  }

  void updateProfile(String nextName, String nextEmail) {
    name = nextName.trim();
    email = nextEmail.trim();
    _save();
    notifyListeners();
  }

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    selectedCategory = value;
    notifyListeners();
  }

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    _save();
    notifyListeners();
  }

  void toggleWishlist(Product product) {
    if (!wishlist.add(product.id)) {
      wishlist.remove(product.id);
    }
    _save();
    notifyListeners();
  }

  void addToCart(Product product) {
    cart.update(
      product.id,
      (line) {
        line.quantity++;
        return line;
      },
      ifAbsent: () => CartLine(product: product),
    );
    notifyListeners();
  }

  void removeFromCart(int productId) {
    cart.remove(productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int delta) {
    final line = cart[productId];
    if (line == null) return;
    line.quantity += delta;
    if (line.quantity <= 0) cart.remove(productId);
    notifyListeners();
  }

  OrderRecord? checkout() {
    if (cart.isEmpty) return null;
    final order = OrderRecord(
      id: 'SP-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      createdAt: DateTime.now(),
      items: cart.values.map((line) => CartLine(product: line.product, quantity: line.quantity)).toList(),
      total: total,
    );
    orders.insert(0, order);
    cart.clear();
    notifyListeners();
    return order;
  }
}
