import 'dart:convert';

import 'package:http/http.dart' as http;
import '../../../../core/error/exception.dart';
import '../../../../core/network/network_info.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  });
}

const baseUrl = 'https://g5-flutter-learning-path-be-tvum.onrender.com/api/v2/';

class RemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client httpClient;
  final NetworkInfo networkInfo;

  RemoteDataSourceImpl({required this.httpClient, required this.networkInfo});

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final loginResponse = await httpClient.post(
      Uri.parse('${baseUrl}auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );

    if (loginResponse.statusCode == 201) {
      final loginBody = json.decode(loginResponse.body);
      final String authToken = loginBody['data']['access_token'];

      final userResponse = await httpClient.get(
        Uri.parse('${baseUrl}users/me'),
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
      Uri.parse('${baseUrl}auth/register'),
      headers: {'content-type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    print({'name': name, 'email': email, 'password': password});
    print('${baseUrl}auth/register');
    print(response.statusCode);
    if (response.statusCode != 201) {
      throw ServerException();
    } else {
      return Future.value();
    }
  }
}
