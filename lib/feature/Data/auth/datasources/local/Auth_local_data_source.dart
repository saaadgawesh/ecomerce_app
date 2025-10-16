abstract class AuthLocalDataSource {
  static Future<void> saveToken(String token) async {}
  static Future<String?> getToken() async {}
}
