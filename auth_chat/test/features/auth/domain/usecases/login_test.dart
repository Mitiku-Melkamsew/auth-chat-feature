import 'package:auth_chat/core/error/failure.dart';
import 'package:auth_chat/features/auth/domain/usecases/login.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helper/fixtures/test_user.dart';
import '../../../../helper/mock/test.mocks.dart';

void main() {
  late Login login;
  late MockUserRepository repository;

  setUp(() {
    repository = MockUserRepository();
    login = Login(repository);
  });

  group('login', () {
    test('should call repository.login and return user on success', () async {
      //  arrange
      when(
        repository.login(email: tUser.email, password: tUser.id),
      ).thenAnswer((_) async => const Right(tUser));
      // act
      final result = await login(email: tUser.email, password: tUser.id);
      // assert
      expect(result, const Right(tUser));
      verify(repository.login(email: tUser.email, password: tUser.id));
      verifyNoMoreInteractions(repository);
    });

    test('should return a Failure when the repository call fails', () async {
      when(
        repository.login(email: tUser.email, password: tUser.id),
      ).thenAnswer((_) async => Left(ServerFailure()));

      final result = await login(email: tUser.email, password: tUser.id);

      expect(result, Left(ServerFailure()));
      verify(repository.login(email: tUser.email, password: tUser.id));
      verifyNoMoreInteractions(repository);
    });
  });
}
