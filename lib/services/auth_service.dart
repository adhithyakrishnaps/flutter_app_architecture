import 'package:shared_preferences/shared_preferences.dart';
import 'hive_service.dart';

class AuthService {
  Future<bool> login(String username, String password) async {
    final user = await HiveService().getUser(username);

    if (user != null && user.password == password) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("login", true);
      await prefs.setString("username", username);
      return true;
    }
    return false;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("login") ?? false;
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("username");
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}