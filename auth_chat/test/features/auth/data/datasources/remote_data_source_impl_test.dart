import 'dart:convert';
import 'package:auth_chat/core/error/exception.dart';
import 'package:auth_chat/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:auth_chat/features/auth/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';

import '../../../../helper/fixtures/fixture_reader.dart';
import '../../../../helper/fixtures/test_user.dart';
import '../../../../helper/mock/test.mocks.dart';

void main() {
  late AuthRemoteDataSourceImpl remoteDataSourceImpl;
  late MockNetworkInfo mockNetworkInfo;
  late MockClient mockClient;

  final tUserModel = UserModel.fromJson(
    json.decode(fixture('user.json'))['data'],
  );

  setUp(() {
    mockClient = MockClient();
    mockNetworkInfo = MockNetworkInfo();
    remoteDataSourceImpl = AuthRemoteDataSourceImpl(
      httpClient: mockClient,
      networkInfo: mockNetworkInfo,
    );
  });

  group('login', () {
    test(
      'should perform a POST request to login and then a GET to /users/me',
      () async {
        // Arrange
        when(
          mockClient.post(
            any,
            headers: anyNamed('headers'),
            body: anyNamed('body'),
          ),
        ).thenAnswer((_) async => http.Response('', 201));

        when(
          mockClient.get(any, headers: anyNamed('headers')),
        ).thenAnswer((_) async => http.Response(fixture('user.json'), 200));
        // Act
        final result = await remoteDataSourceImpl.login(
          email: tUser.email,
          password: tUser.id,
        );
        // Assert
        expect(result, equals(tUserModel));
      },
    );

    test(
      'should throw a ServerException when the login response code is not 201',
      () async {
        // Arrange
        when(
          mockClient.post(
            any,
            headers: anyNamed('headers'),
            body: anyNamed('body'),
          ),
        ).thenAnswer((_) async => http.Response('', 404));
        // Act
        final call = remoteDataSourceImpl.login;
        // Assert
        expect(
          () => call(email: tUser.email, password: tUser.id),
          throwsA(isA<ServerException>()),
        );
      },
    );

    test(
      'should throw a ServerException when the get user response code is not 200',
      () async {
        // Arrange
        when(
          mockClient.post(
            any,
            headers: anyNamed('headers'),
            body: anyNamed('body'),
          ),
        ).thenAnswer((_) async => http.Response('', 201));

        when(
          mockClient.get(any, headers: anyNamed('headers')),
        ).thenAnswer((_) async => http.Response('', 404));
        // Act
        final call = remoteDataSourceImpl.login;
        // Assert
        expect(
          () => call(email: tUser.email, password: tUser.id),
          throwsA(isA<ServerException>()),
        );
      },
    );
  });

  group('signup', () {
    test('should perform a POST request to the register endpoint', () async {
      // Arrange
      when(
        mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        ),
      ).thenAnswer((_) async => http.Response('', 201));
      // Act
      await remoteDataSourceImpl.signup(
        name: tUser.name,
        email: tUser.email,
        password: tUser.id,
      );
      // Assert
      verify(
        mockClient.post(
          Uri.parse('${baseUrl}auth/register'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'name': tUser.name,
            'email': tUser.email,
            'password': tUser.id,
          }),
        ),
      );
    });

    test(
      'should throw a ServerException when the response code is not 201',
      () async {
        // Arrange
        when(
          mockClient.post(
            any,
            headers: anyNamed('headers'),
            body: anyNamed('body'),
          ),
        ).thenAnswer((_) async => http.Response('', 402));

        // Act
        final call = remoteDataSourceImpl.signup;
        // Assert
        expect(
          () => call(name: tUser.name, email: tUser.email, password: tUser.id),
          throwsA(isA<ServerException>()),
        );
      },
    );
  });
}
