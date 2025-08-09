import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/chat.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_local_data_source.dart';
import '../datasources/chat_remote_data_source.dart';

class ChatRepositoryImpl implements ChatRepository {
  final NetworkInfo networkInfo;
  final ChatLocalDataSource chatLocalDataSource;
  final ChatRemoteDataSource chatRemoteDataSource;

  ChatRepositoryImpl({
    required this.networkInfo,
    required this.chatLocalDataSource,
    required this.chatRemoteDataSource,
  });
  @override
  Future<Either<Failure, void>> deleteChat({required String chatId}) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await chatRemoteDataSource.deleteChat(chatId: chatId);
        return Right(result);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, Chat>> getChat({required String chatId}) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await chatRemoteDataSource.getChat(chatId: chatId);
        return Right(result);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<Chat>>> getChats() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await chatRemoteDataSource.getChats();
        return Right(result);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, Chat>> startChat({required String userId}) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await chatRemoteDataSource.startChat(userId: userId);
        return Right(result);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
