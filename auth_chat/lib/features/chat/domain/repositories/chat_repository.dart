import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<Chat>>> getChats();
  Future<Either<Failure, Chat>> getChat({required String chatId});
  Future<Either<Failure, Chat>> startChat({required String userId});
  Future<Either<Failure, void>> deleteChat({required String chatId});
}
