import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../repositories/chat_repository.dart';

class DeleteChat {
  final ChatRepository repository;

  DeleteChat({required this.repository});
  Future<Either<Failure, void>> call({required String chatId}){
    return repository.deleteChat(chatId: chatId);
  }
}