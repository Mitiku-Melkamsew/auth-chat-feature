import 'package:auth_chat/core/error/failure.dart';
import 'package:auth_chat/features/auth/domain/usecases/signup.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helper/fixtures/test_user.dart';
import '../../../../helper/mock/test.mocks.dart';

void main() {
  late Signup signup;
  late MockUserRepository repository;

  const tName = 'Test User';
  const tEmail = 'test@example.com';
  const tPassword = 'password';

  setUp(() {
    repository = MockUserRepository();
    signup = Signup(repository);
  });

  group('signup', () {
    test('should call repository.signup and return user on success', () async {
      // Arrange
      when(repository.signup(name: tName, email: tEmail, password: tPassword))
          .thenAnswer((_) async => const Right(tUser));

      // Act
      final result = await signup(name: tName, email: tEmail, password: tPassword);

      // Assert
      expect(result, const Right(tUser));
      verify(repository.signup(name: tName, email: tEmail, password: tPassword));
      verifyNoMoreInteractions(repository);
    });

    test('should return a Failure when the repository call fails', () async {
      // Arrange
      final serverFailure = ServerFailure();
      when(repository.signup(name: tName, email: tEmail, password: tPassword))
          .thenAnswer((_) async => Left(serverFailure));

      // Act
      final result = await signup(name: tName, email: tEmail, password: tPassword);

      // Assert
      expect(result, Left(serverFailure));
      verify(repository.signup(name: tName, email: tEmail, password: tPassword));
      verifyNoMoreInteractions(repository);
    });
  });
}