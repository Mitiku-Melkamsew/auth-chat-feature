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

  AuthRemoteDataSourceImpl({
    required this.httpClient,
    required this.auth,
  });

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final loginResponse = await httpClient.post(
      Uri.parse('${authUrl}auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );

    if (loginResponse.statusCode == 201) {
      final loginBody = json.decode(loginResponse.body);
      final String authToken = loginBody['data']['access_token'];
      
      // ! to be changed to return the token.
      auth.cacheToken(authToken);


      final userResponse = await httpClient.get(
        Uri.parse('${authUrl}users/me'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
      );
      if (userResponse.statusCode == 200) {
        final userBody = json.decode(userResponse.body);
        return UserModel.fromJson(userBody['data']);
      } else {
        throw ServerException();
      }
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await httpClient.post(
      Uri.parse('${authUrl}auth/register'),
      headers: {'content-type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );

    if (response.statusCode != 201) {
      throw ServerException();
    } else {
      return Future.value();
    }
  }
}
