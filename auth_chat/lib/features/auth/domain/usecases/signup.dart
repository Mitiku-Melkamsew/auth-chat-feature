import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class Signup {
  final UserRepository repository;

  Signup(this.repository);
  Future<Either<Failure, User>> call({
    required String name,
    required String email,
    required String password,
  }) async {
    return await repository.signup(
      name: name,
      email: email,
      password: password,
    );
  }
}
