import 'dart:async';
import 'dart:convert';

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

  AuthRemoteDataSourceImpl({required this.httpClient, required this.auth});

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final loginResponse = await httpClient
          .post(
            Uri.parse('${authUrl}auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'email': email, 'password': password}),
          )
          .timeout(_timeout);

      if (loginResponse.statusCode == 201) {
        final loginBody = json.decode(loginResponse.body);
        final String authToken = loginBody['data']['access_token'];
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
        if (userResponse.statusCode == 200) {
          final userBody = json.decode(userResponse.body);
          print(userBody);
          final user = UserModel.fromJson(userBody['data']);

          return user;
        } else {
          throw ServerException();
        }
      } else {
        throw ServerException();
      }
    } on TimeoutException catch (e) {
      throw ServerException();
    } on ServerException {
      rethrow;
    } catch (e) {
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
      if (response.statusCode != 201) {
        throw ServerException();
      }
      return Future.value();
    } on TimeoutException catch (e) {
      throw ServerException();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException();
    }
  }
}
