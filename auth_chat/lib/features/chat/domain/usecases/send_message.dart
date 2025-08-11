import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../repositories/message_repository.dart';

class SendMessage {
  final MessageRepository repository;

  SendMessage({required this.repository});

  Future<Either<Failure, void>> call({required String content, required String chatId}){
    return repository.sendMessage(content: content, chatId: chatId);
  }

}