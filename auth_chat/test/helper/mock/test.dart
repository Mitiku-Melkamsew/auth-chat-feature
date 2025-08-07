import 'package:auth_chat/core/network/network_info.dart';
import 'package:auth_chat/features/auth/data/datasources/local_data_source.dart';
import 'package:auth_chat/features/auth/data/datasources/remote_data_source.dart';
import 'package:auth_chat/features/auth/domain/repositories/user_repository.dart';
import 'package:mockito/annotations.dart';

@GenerateMocks([UserRepository, RemoteDataSource, LocalDataSource, NetworkInfo])
void main() {
  
}