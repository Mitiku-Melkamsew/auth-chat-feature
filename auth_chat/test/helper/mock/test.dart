import 'package:auth_chat/core/network/network_info.dart';
import 'package:auth_chat/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:auth_chat/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:auth_chat/features/auth/domain/repositories/user_repository.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:shared_preferences/shared_preferences.dart';

@GenerateMocks([
  UserRepository,
  AuthRemoteDataSource,
  AuthLocalDataSource,
  NetworkInfo,
  SharedPreferences,
  http.Client,
])
void main() {}
