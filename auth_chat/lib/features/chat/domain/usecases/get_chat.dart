import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat.dart';
import '../repositories/chat_repository.dart';

class GetChat {
  final ChatRepository repository;

  GetChat({required this.repository});
  Future<Either<Failure, Chat>> call({required String chatId}){
    return repository.getChat(chatId: chatId);
  }
}