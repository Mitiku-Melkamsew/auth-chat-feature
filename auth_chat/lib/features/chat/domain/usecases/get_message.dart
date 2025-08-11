import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/message.dart';
import '../repositories/message_repository.dart';

class GetMessage {
  final MessageRepository repository;

  GetMessage({required this.repository});
  Future<Either<Failure, List<Message>>> call(String chatId){
    return repository.getMessages(chatId);
  }

}