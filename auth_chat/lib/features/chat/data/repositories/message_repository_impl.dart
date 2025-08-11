import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/chat_remote_data_source.dart';

class MessageRepositoryImpl implements MessageRepository {
  // Expose connect for Bloc to call
  Future<void> connect() async {
    await chatRemoteDataSource.connect();
  }
  final NetworkInfo networkInfo;
  final ChatRemoteDataSource chatRemoteDataSource;

  MessageRepositoryImpl({
    required this.networkInfo,
    required this.chatRemoteDataSource,
  });

  @override
  Future<Either<Failure, List<Message>>> getMessages(String chatId) async {
    if (await networkInfo.isConnected) {
      try {
        final messages = await chatRemoteDataSource.getMessages(chatId: chatId);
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
    required String chatId,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await chatRemoteDataSource.sendMessage(
          content: content,
          chatId: chatId,
        );
        return const Right(null);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
  
  @override
  Future<Either<Failure, Stream<Message>>> getMessageStream() async {
        if (await networkInfo.isConnected) {
      try {
        final messages = chatRemoteDataSource.getMessageStream();
        return Right(messages);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
