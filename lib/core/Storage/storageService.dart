import 'package:get_storage/get_storage.dart';

class StorageService {
  final GetStorage _box = GetStorage();

  Future<void> saveToken(String token) async {
    await _box.write("token", token);
  }

  Future<void> saveUser(dynamic user) async {
    await _box.write("listUser", user);
  }

  String? getToken() {
    return _box.read("token");
  }

  dynamic getUser() {
    return _box.read("listUser");
  }

  Future<void> removeToken() async {
    await _box.remove("token");
  }

  Future<void> removeUser() async {
    await _box.remove("listUser");
  }

  Future<void> logout() async {
    await _box.remove("token");
    await _box.remove("listUser");
  }

  bool isLoggedIn() {
    final token = _box.read("token");
    return token != null && token.toString().isNotEmpty;
  }
}
