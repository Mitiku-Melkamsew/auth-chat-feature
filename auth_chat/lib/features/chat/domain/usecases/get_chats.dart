import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat.dart';
import '../repositories/chat_repository.dart';

class GetChats {
  final ChatRepository repository;

  GetChats({required this.repository});
  Future<Either<Failure, List<Chat>>> call(){
    return repository.getChats();
  }
}