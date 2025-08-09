import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  Future<void> clearToken();
}

// ignore: constant_identifier_names
const _CACHED_AUTH_TOKEN = 'CACHED_AUTH_TOKEN';

class LocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<void> cacheToken(String token) {
    return sharedPreferences.setString(_CACHED_AUTH_TOKEN, token);
  }

  @override
  Future<void> clearToken() {
    return sharedPreferences.remove(_CACHED_AUTH_TOKEN);
  }
}
