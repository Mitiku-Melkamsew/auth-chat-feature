import 'package:auth_chat/core/error/failure.dart';
import 'package:auth_chat/features/auth/domain/usecases/logout.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helper/mock/test.mocks.dart';


void main() {
  late Logout logout;
  late MockUserRepository repository;

  setUp(() {
    repository = MockUserRepository();
    logout = Logout(repository);
  });

  group('logout', () {
    test('should call repository.logout on success', () async {
      // Arrange
      when(repository.logout())
          .thenAnswer((_) async => const Right(null));

      // Act
      await logout();

      // Assert
      verify(repository.logout());
      verifyNoMoreInteractions(repository);
    });

    test('should return a Failure when the repository call fails', () async {
      // Arrange
      final serverFailure = ServerFailure();
      when(repository.logout())
          .thenAnswer((_) async => Left(serverFailure));

      // Act
      final result = await logout();

      // Assert
      expect(result, Left(serverFailure));
      verify(repository.logout());
      verifyNoMoreInteractions(repository);
    });
  });
}