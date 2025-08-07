import 'package:auth_chat/core/error/exception.dart';
import 'package:auth_chat/core/error/failure.dart';
import 'package:auth_chat/features/auth/data/models/user_model.dart';
import 'package:auth_chat/features/auth/data/repositories/user_repository_impl.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helper/fixtures/test_user.dart';
import '../../../../helper/mock/test.mocks.dart';

void main() {
  late UserRepositoryImpl userRepositoryImpl;
  late MockRemoteDataSource mockRemoteDataSource;
  late MockLocalDataSource mockLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;

  final tUserModel = UserModel(id: tUser.id, name: tUser.name, email: tUser.email);

  setUp(() {
    mockRemoteDataSource = MockRemoteDataSource();
    mockLocalDataSource = MockLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    userRepositoryImpl = UserRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  void runTestsOnline(Function body) {
    group('device is online', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      });
      body();
    });
  }

  void runTestsOffline(Function body) {
    group('device is offline', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      });
      body();
    });
  }

  group('signup', () {
    runTestsOnline(() {
      test('should call remote data source', () async {
        // Arrange
        when(
          mockRemoteDataSource.signup(
            name: tUser.name,
            email: tUser.email,
            password: tUser.id,
          ),
        ).thenAnswer((_) async => const Right(null));

        // Act
        await userRepositoryImpl.signup(
          name: tUser.name,
          email: tUser.email,
          password: tUser.id,
        );

        // Assert
        verify(
          mockRemoteDataSource.signup(
            name: tUser.name,
            email: tUser.email,
            password: tUser.id,
          ),
        );
        verifyNoMoreInteractions(mockRemoteDataSource);
        verifyZeroInteractions(mockLocalDataSource);
      });

      test(
        'should return ServerFailure when the remote data source call fails',
        () async {
          // Arrange
          when(
            mockRemoteDataSource.signup(
              name: tUser.name,
              email: tUser.email,
              password: tUser.id,
            ),
          ).thenThrow(ServerException());

          // Act
          final result = await userRepositoryImpl.signup(
            name: tUser.name,
            email: tUser.email,
            password: tUser.id,
          );

          // Assert
          expect(result, Left(ServerFailure()));
          verify(
            mockRemoteDataSource.signup(
              name: tUser.name,
              email: tUser.email,
              password: tUser.id,
            ),
          );
          verifyZeroInteractions(mockLocalDataSource);
        },
      );
    });

    runTestsOffline(() {
      test('should return OfflineFailure when the device is offline', () async {
        // Act
        final result = await userRepositoryImpl.signup(
          name: tUser.name,
          email: tUser.email,
          password: tUser.id,
        );

        // Assert
        expect(result, Left(OfflineFailure()));
        verifyZeroInteractions(mockRemoteDataSource);
        verifyZeroInteractions(mockLocalDataSource);
      });
    });
  });

  group('login', () {
    runTestsOnline(() {
      test(
        'should call remote data source, get user and return it on success',
        () async {
          // Arrange
          when(
            mockRemoteDataSource.login(email: tUser.email, password: tUser.id),
          ).thenAnswer((_) async => tUserModel);

          // Act
          final result = await userRepositoryImpl.login(
            email: tUser.email,
            password: tUser.id,
          );

          // Assert
          expect(result, Right(tUserModel));
          verify(
            mockRemoteDataSource.login(email: tUser.email, password: tUser.id),
          );
          verifyNoMoreInteractions(mockRemoteDataSource);
          verifyNoMoreInteractions(mockLocalDataSource);
        },
      );

      test(
        'should return ServerFailure when the remote data source call fails',
        () async {
          // Arrange
          when(
            mockRemoteDataSource.login(email: tUser.email, password: tUser.id),
          ).thenThrow(ServerException());

          // Act
          final result = await userRepositoryImpl.login(
            email: tUser.email,
            password: tUser.id,
          );

          // Assert
          expect(result, Left(ServerFailure()));
          verify(
            mockRemoteDataSource.login(email: tUser.email, password: tUser.id),
          );
          verifyZeroInteractions(mockLocalDataSource);
        },
      );
    });

    runTestsOffline(() {
      test('should return OfflineFailure when the device is offline', () async {
        // Act
        final result = await userRepositoryImpl.login(
          email: tUser.email,
          password: tUser.id,
        );

        // Assert
        expect(result, Left(OfflineFailure()));
        verifyZeroInteractions(mockRemoteDataSource);
        verifyZeroInteractions(mockLocalDataSource);
      });
    });
  });

  group('logout', () {
    test('should call local data source to clear token', () async {
      // Arrange
      // No need to mock a return value for a void method that completes successfully.
      when(
        mockLocalDataSource.clearToken(),
      ).thenAnswer((_) async => Future.value());

      // Act
      final result = await userRepositoryImpl.logout();

      // Assert
      expect(result, const Right(null));
      verify(mockLocalDataSource.clearToken());
      verifyNoMoreInteractions(mockLocalDataSource);
      verifyZeroInteractions(mockRemoteDataSource);
      verifyZeroInteractions(mockNetworkInfo);
    });

    test('should return CacheFailure when clearing the token fails', () async {
      // Arrange
      when(mockLocalDataSource.clearToken()).thenThrow(CacheException());

      // Act
      final result = await userRepositoryImpl.logout();

      // Assert
      expect(result, Left(CacheFailure()));
      verify(mockLocalDataSource.clearToken());
      verifyNoMoreInteractions(mockLocalDataSource);
    });
  });
}
