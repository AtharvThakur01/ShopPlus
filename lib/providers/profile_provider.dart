import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class ProfileProvider extends ChangeNotifier {
  UserProfile _profile = UserProfile.empty();

  UserProfile get profile => _profile;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final s = p.getString('profile');
    if (s != null) {
      _profile = UserProfile.fromJson(jsonDecode(s));
      notifyListeners();
    }
  }

  Future<void> save(UserProfile prof) async {
    _profile = prof;
    final p = await SharedPreferences.getInstance();
    await p.setString('profile', jsonEncode(prof.toJson()));
    notifyListeners();
  }
}