import 'package:hive/hive.dart';

class UserRepository {
  final Box userBox = Hive.box('users'); // box penyimpanan user

  /// Simpan data user ke Hive
  Future<void> registerUser(String username, String password) async {
    await userBox.put(username, {
      'username': username,
      'password': password,
    });
  }

  /// Mengecek apakah username sudah ada
  bool userExists(String username) {
    return userBox.containsKey(username);
  }

  /// Validasi login (cocokkan username + password)
  bool loginUser(String username, String password) {
    if (!userBox.containsKey(username)) return false;

    final savedUser = userBox.get(username);
    return savedUser['password'] == password;
  }

  /// Ambil data user berdasarkan username
  Map<String, dynamic>? getUser(String username) {
    if (!userBox.containsKey(username)) return null;
    return Map<String, dynamic>.from(userBox.get(username));
  }
}
