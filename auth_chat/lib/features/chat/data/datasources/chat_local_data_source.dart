import '../../../auth/data/datasources/auth_local_data_source.dart';

abstract class ChatLocalDataSource {
  Future<String> getToken();
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  final AuthLocalDataSource authLocalDataSource;
  ChatLocalDataSourceImpl(this.authLocalDataSource);

  @override
  Future<String> getToken() {
    return authLocalDataSource.getToken();
  }
}
