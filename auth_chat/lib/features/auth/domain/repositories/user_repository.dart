import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> signup({
    required String name,
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> logout();
}
