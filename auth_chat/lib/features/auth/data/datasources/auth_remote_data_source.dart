import 'dart:convert';
import 'dart:async';
import 'dart:developer' as dev;

import 'package:http/http.dart' as http;
import '../../../../core/constants/constants.dart';
import '../../../../core/error/exception.dart';
import '../models/user_model.dart';
import 'auth_local_data_source.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  });
}

const authUrl = '$baseUrl/api/v2/';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client httpClient;
  final AuthLocalDataSource auth;
  static const Duration _timeout = Duration(seconds: 15);

  void _log(String msg, {Object? error}) {
    // Central logging hook; can be toggled or redirected later.
    dev.log('[AuthRemote] $msg', name: 'AuthRemoteDataSource', error: error);
  }

  AuthRemoteDataSourceImpl({required this.httpClient, required this.auth});

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      _log('Login request -> email=$email');
      final loginResponse = await httpClient
          .post(
            Uri.parse('${authUrl}auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'email': email, 'password': password}),
          )
          .timeout(_timeout);

      _log('Login response status=${loginResponse.statusCode}');

      if (loginResponse.statusCode == 201) {
        final loginBody = json.decode(loginResponse.body);
        final String authToken = loginBody['data']['access_token'];
        _log('Token received (len=${authToken.length}) - caching');
        // Fire and forget; await not strictly necessary but we can await for safety
        await auth.cacheToken(authToken);

        final userResponse = await httpClient
            .get(
              Uri.parse('${authUrl}users/me'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $authToken',
              },
            )
            .timeout(_timeout);
        _log('Profile response status=${userResponse.statusCode}');
        if (userResponse.statusCode == 200) {
          final userBody = json.decode(userResponse.body);
          print(userBody);
          final user = UserModel.fromJson(userBody['data']);

          return user;
        } else {
          _log('Unexpected profile status ${userResponse.statusCode}');
          throw ServerException();
        }
      } else {
        _log(
          'Unexpected login status ${loginResponse.statusCode} bodySnippet=${loginResponse.body.substring(0, loginResponse.body.length.clamp(0, 300))}',
        );
        throw ServerException();
      }
    } on TimeoutException catch (e) {
      _log('Login timeout after ${_timeout.inSeconds}s', error: e);
      throw ServerException();
    } on ServerException {
      rethrow;
    } catch (e) {
      _log('Login unknown error', error: e);
      throw ServerException();
    }
  }

  @override
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _log('Signup request -> name=$name email=$email');
      final response = await httpClient
          .post(
            Uri.parse('${authUrl}auth/register'),
            headers: {'content-type': 'application/json'},
            body: jsonEncode({
              'name': name,
              'email': email,
              'password': password,
            }),
          )
          .timeout(_timeout);
      _log('Signup response status=${response.statusCode}');
      if (response.statusCode != 201) {
        _log(
          'Signup failed status=${response.statusCode} bodySnippet=${response.body.substring(0, response.body.length.clamp(0, 300))}',
        );
        throw ServerException();
      }
      return Future.value();
    } on TimeoutException catch (e) {
      _log('Signup timeout after ${_timeout.inSeconds}s', error: e);
      throw ServerException();
    } on ServerException {
      rethrow;
    } catch (e) {
      _log('Signup unknown error', error: e);
      throw ServerException();
    }
  }
}
