import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/network_info.dart';
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/user_repository_impl.dart';
import 'features/auth/domain/repositories/user_repository.dart';
import 'features/auth/domain/usecases/login.dart';
import 'features/auth/domain/usecases/logout.dart';
import 'features/auth/domain/usecases/signup.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/chat/data/datasources/chat_local_data_source.dart';
import 'features/chat/data/datasources/chat_remote_data_source.dart';
import 'features/chat/data/repositories/chat_repository_impl.dart';
import 'features/chat/data/repositories/message_repository_impl.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/domain/repositories/message_repository.dart';
import 'features/chat/domain/usecases/connect_socket.dart';
import 'features/chat/domain/usecases/delete_chat.dart';
import 'features/chat/domain/usecases/get_chat.dart';
import 'features/chat/domain/usecases/get_chats.dart';
import 'features/chat/domain/usecases/get_message.dart';
import 'features/chat/domain/usecases/get_message_sream.dart';
import 'features/chat/domain/usecases/send_message.dart';
import 'features/chat/domain/usecases/start_chat.dart';
import 'features/chat/presentation/bloc/chat_list/chat_list_bloc.dart';
import 'features/chat/presentation/bloc/chat_room/chat_room_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance());
  // BLoC
  sl.registerFactory(() => AuthBloc(signup: sl(), login: sl(), logout: sl()));
  sl.registerFactory(
    () => ChatListBloc(getChats: sl(), deleteChat: sl(), startChat: sl()),
  );
  sl.registerFactory(
    () =>
        ChatRoomBloc(getMessage: sl(), sendMessage: sl(), connectSocket: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => Signup(sl()));
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  // Chat use cases
  sl.registerLazySingleton(() => GetChats(repository: sl()));
  sl.registerLazySingleton(() => GetChat(repository: sl()));
  sl.registerLazySingleton(() => DeleteChat(repository: sl()));
  sl.registerLazySingleton(() => StartChat(repository: sl()));
  sl.registerLazySingleton(() => GetMessage(repository: sl()));
  sl.registerLazySingleton(() => SendMessage(repository: sl()));
  sl.registerLazySingleton(() => GetMessageSream(repository: sl()));
  sl.registerLazySingleton(() => ConnectSocket(repository: sl()));

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(networkInfo: sl(), chatRemoteDataSource: sl()),
  );
  sl.registerLazySingleton<MessageRepository>(
    () => MessageRepositoryImpl(networkInfo: sl(), chatRemoteDataSource: sl()),
  );

  // Data sources
  // Remote data source
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(httpClient: sl(), auth: sl()),
  );
  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(authLocalDataSource: sl(), client: sl()),
  );

  // Local data source
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ChatLocalDataSource>(
    () => ChatLocalDataSourceImpl(sl()),
  );
  // Core
  // Network info
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
}
