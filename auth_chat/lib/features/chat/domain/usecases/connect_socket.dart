// No imports needed except repository
import '../repositories/message_repository.dart';

class ConnectSocket {
  final MessageRepository repository;
  ConnectSocket({required this.repository});

  Future<void> call() async {
    await repository.connect();
  }
}
