import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/message.dart';
import '../repositories/message_repository.dart';

class GetMessageSream {
  final MessageRepository repository;

  GetMessageSream({required this.repository});
  Future<Either<Failure, Stream<Message>>> call(){
    return repository.getMessageStream();
  }

}