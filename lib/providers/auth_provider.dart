import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final _api = ApiService();
  String? _token;
  bool _loading = false;
  bool _darkMode = false;

  String? get token => _token;

  bool get isLoading => _loading;

  bool get isLoggedIn => _token != null;

  bool get darkMode => _darkMode;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    _token = p.getString('token');
    _darkMode = p.getBool('darkMode') ?? false;
    notifyListeners();
  }

  Future<bool> login(String u, String pw) async {
    _loading = true;
    notifyListeners();
    final t = await _api.login(u, pw);
    _loading = false;
    if (t != null) {
      _token = t;
      final p = await SharedPreferences.getInstance();
      await p.setString('token', t);
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  Future<bool> signup(
      {required String username, required String password, required String email, required String name, required String phone}) async {
    _loading = true;
    notifyListeners();
    final ok = await _api.signup(username: username,
        password: password,
        email: email,
        name: name,
        phone: phone);
    _loading = false;
    notifyListeners();
    return ok;
  }

  Future<void> logout() async {
    _token = null;
    final p = await SharedPreferences.getInstance();
    await p.remove('token');
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _darkMode = !_darkMode;
    final p = await SharedPreferences.getInstance();
    await p.setBool('darkMode', _darkMode);
    notifyListeners();
  }
}