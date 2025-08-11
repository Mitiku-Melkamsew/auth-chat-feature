import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/error/exception.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  Future<void> clearToken();
  Future<String> getToken();
}

// ignore: constant_identifier_names
const String _CACHED_AUTH_TOKEN = 'CACHED_AUTH_TOKEN';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<void> cacheToken(String token) {
    return sharedPreferences.setString(_CACHED_AUTH_TOKEN, token);
  }

  @override
  Future<void> clearToken() {
    return sharedPreferences.remove(_CACHED_AUTH_TOKEN);
  }
  
   @override
  Future<String> getToken() {
    final token = sharedPreferences.getString(_CACHED_AUTH_TOKEN);
    if (token != null) {
      return Future.value(token);
    } else {
      throw CacheException();
    }
  }
}
