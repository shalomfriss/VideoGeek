import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/platform_auth.dart';
import '../models/video_bookmark.dart';

class AuthService {
  static const String _authPrefix = 'auth_';

  Future<void> saveAuth(PlatformAuth auth) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_authPrefix${auth.platform.name}',
      jsonEncode(auth.toJson()),
    );
  }

  Future<PlatformAuth?> getAuth(Platform platform) async {
    final prefs = await SharedPreferences.getInstance();
    final String? authJson = prefs.getString('$_authPrefix${platform.name}');
    if (authJson == null) return null;
    return PlatformAuth.fromJson(jsonDecode(authJson));
  }

  Future<Map<Platform, PlatformAuth>> getAllAuths() async {
    final Map<Platform, PlatformAuth> auths = {};
    for (final platform in Platform.values) {
      final auth = await getAuth(platform);
      if (auth != null) {
        auths[platform] = auth;
      } else {
        auths[platform] = PlatformAuth(platform: platform);
      }
    }
    return auths;
  }

  Future<void> logout(Platform platform) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_authPrefix${platform.name}');
  }

  Future<void> logoutAll() async {
    for (final platform in Platform.values) {
      await logout(platform);
    }
  }
}
