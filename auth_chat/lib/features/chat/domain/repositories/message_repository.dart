import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/message.dart';

abstract class MessageRepository {
  Future<Either<Failure, List<Message>>> getMessages(String chatId);
  Future<Either<Failure, Stream<Message>>> getMessageStream();
  Future<void> connect();
  Future<Either<Failure, void>> sendMessage({
    required String content,
    required String chatId,
  });
}
