import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat.dart';
import '../repositories/chat_repository.dart';

class StartChat {
  final ChatRepository repository;

  StartChat({required this.repository});
  Future<Either<Failure, Chat>> call({required String userId}){
    return repository.startChat(userId: userId);
  }

}