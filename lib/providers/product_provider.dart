import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final _api = ApiService();
  List<String> _categories = [];
  String? _selectedCategory;
  List<Product> _products = [];
  bool _loading = false;

  List<String> get categories => _categories;

  String? get selectedCategory => _selectedCategory;

  List<Product> get products => _products;

  bool get isLoading => _loading;

  Future<void> loadInitial() async {
    _loading = true;
    notifyListeners();
    _categories = await _api.fetchCategories();
    await selectCategory(null);
    _loading = false;
    notifyListeners();
  }

  Future<void> selectCategory(String? c) async {
    _selectedCategory = c;
    _loading = true;
    notifyListeners();
    _products = await _api.fetchProducts(category: c);
    _loading = false;
    notifyListeners();
  }
}