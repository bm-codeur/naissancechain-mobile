class AuthService {
  static Future<bool> login(String phone, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    // Simulation (à remplacer par API Django)
    if (phone == "620000000" && password == "123456") {
      return true;
    }
    return false;
  }
}