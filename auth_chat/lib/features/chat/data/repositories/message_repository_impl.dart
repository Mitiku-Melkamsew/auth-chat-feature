import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/chat_local_data_source.dart';
import '../datasources/chat_remote_data_source.dart';

class MessageRepositoryImpl implements MessageRepository {
  final NetworkInfo networkInfo;
  final ChatLocalDataSource chatLocalDataSource;
  final ChatRemoteDataSource chatRemoteDataSource;

  MessageRepositoryImpl({
    required this.networkInfo,
    required this.chatLocalDataSource,
    required this.chatRemoteDataSource,
  });

  @override
  Future<Either<Failure, List<Message>>> getMessages() async {
    if (await networkInfo.isConnected) {
      try {
        final messages = await chatRemoteDataSource.getMessages();
        return Right(messages);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage({
    required String content,
    required String userId,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await chatRemoteDataSource.sendMessage(
          content: content,
          userId: userId,
        );
        return const Right(null);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
