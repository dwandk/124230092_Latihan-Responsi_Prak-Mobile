import 'package:shared_preferences/shared_preferences.dart';
import '../repositories/user_repository.dart';

class AuthController {
  final UserRepository _userRepository = UserRepository();

  /// REGISTER USER
  Future<String?> register(String username, String password) async {
    // cek apakah username sudah digunakan
    if (_userRepository.userExists(username)) {
      return "Username sudah digunakan!";
    }

    // simpan ke Hive
    await _userRepository.registerUser(username, password);

    return null; // null = sukses
  }

  /// LOGIN USER
  Future<String?> login(String username, String password) async {
    bool success = _userRepository.loginUser(username, password);

    if (!success) {
      return "Username atau password salah!";
    }

    // simpan session login
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("loggedInUser", username);

    return null; // sukses
  }

  /// CHECK SESSION (apakah user sudah login)
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey("loggedInUser");
  }

  /// GET USERNAME YANG LOGIN
  Future<String?> getLoggedInUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("loggedInUser");
  }

  /// LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("loggedInUser");
  }
}
