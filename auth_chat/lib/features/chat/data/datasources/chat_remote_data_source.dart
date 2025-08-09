import '../../domain/entities/chat.dart';
import '../../domain/entities/message.dart';

abstract class ChatRemoteDataSource {
  Future<List<Chat>> getChats();
  Future<Chat> getChat({required String chatId});
  Future<Chat> startChat({required String userId});
  Future<void> deleteChat({required String chatId});
  Future<List<Message>> getMessages();
  Future<void> sendMessage({required String content, required String userId});
}
