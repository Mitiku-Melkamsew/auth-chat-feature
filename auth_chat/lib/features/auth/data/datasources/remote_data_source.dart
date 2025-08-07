import '../models/user_model.dart';

abstract class RemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  });
}
