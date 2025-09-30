import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String base = 'https://fakestoreapi.com';

  Future<String?> login(String u, String p) async {
    final res = await http.post(
        Uri.parse('$base/auth/login'), body: {'username': u, 'password': p});
    if (res.statusCode == 200) {
      final d = jsonDecode(res.body);
      return d['token'];
    }
    return null;
  }

  Future<bool> signup(
      {required String username, required String password, required String email, required String name, required String phone}) async {
    final res = await http.post(
        Uri.parse('$base/users'), headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'username': username,
          'password': password,
          'name': {'firstname': name
              .split(' ')
              .first, 'lastname': name.split(' ').skip(1).join(' ')},
          'address': {
            'city': 'city',
            'street': 'street',
            'number': 1,
            'zipcode': '00000',
            'geolocation': {'lat': '0', 'long': '0'}
          },
          'phone': phone
        }));
    return res.statusCode == 200 || res.statusCode == 201;
  }

  Future<List<String>> fetchCategories() async {
    final r = await http.get(Uri.parse('$base/products/categories'));
    if (r.statusCode == 200) {
      return (jsonDecode(r.body) as List).cast<String>();
    }
    return [];
  }

  Future<List<Product>> fetchProducts({String? category}) async {
    final ep = category == null
        ? '$base/products'
        : '$base/products/category/${Uri.encodeComponent(category)}';
    final r = await http.get(Uri.parse(ep));
    if (r.statusCode == 200) {
      final data = jsonDecode(r.body) as List;
      return data.map((e) => Product.fromJson(e)).toList();
    }
    return [];
  }
}