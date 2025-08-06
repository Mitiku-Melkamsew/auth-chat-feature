import 'package:auth_chat/core/error/failure.dart';
import 'package:auth_chat/features/auth/domain/usecases/login.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helper/mock/test.mocks.dart';


void main() {
  late Login login;
  late MockUserRepository repository;

  const tEmail = 'test@example.com';
  const tPassword = 'password';

  setUp(() {
    repository = MockUserRepository();
    login = Login(repository);
  });

  group('login', () {
    test('should call repository.login and return user on success', () async {
      // Arrange
      when(repository.login(email: tEmail, password: tPassword))
          .thenAnswer((_) async => const Right(''));

      // Act
      final result = await login(email: tEmail, password: tPassword);

      // Assert
      expect(result, const Right(''));
      verify(repository.login(email: tEmail, password: tPassword));
      verifyNoMoreInteractions(repository);
    });

    test('should return a Failure when the repository call fails', () async {
      // Arrange
      final serverFailure = ServerFailure();
      when(repository.login(email: tEmail, password: tPassword))
          .thenAnswer((_) async => Left(serverFailure));

      // Act
      final result = await login(email: tEmail, password: tPassword);

      // Assert
      expect(result, Left(serverFailure));
      verify(repository.login(email: tEmail, password: tPassword));
      verifyNoMoreInteractions(repository);
    });
  });
}