import 'package:bloc/bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../domain/usecases/delete_chat.dart';
import '../../../domain/usecases/get_chats.dart';
import '../../../domain/usecases/start_chat.dart';
import 'chat_list_event.dart';
import 'chat_list_state.dart';

class ChatListBloc extends Bloc<ChatListEvent, ChatListState> {
  final GetChats _getChats;
  final DeleteChat _deleteChat;
  final StartChat _startChat;

  ChatListBloc({
    required GetChats getChats,
    required DeleteChat deleteChat,
    required StartChat startChat,
  }) : _getChats = getChats,
       _deleteChat = deleteChat,
       _startChat = startChat,
       super(ChatListInitial()) {
    on<ChatListRequested>(_onRequested);
    on<ChatListRefreshed>(_onRequested);
    on<ChatDeletedEvent>(_onDelete);
    on<ChatStartedEvent>(_onStartChat);
  }

  Future<void> _onRequested(
    ChatListEvent event,
    Emitter<ChatListState> emit,
  ) async {
    emit(ChatListLoading());
    final result = await _getChats();
    result.fold(
      (f) => emit(ChatListError(_mapFailure(f))),
      (chats) => emit(ChatListLoaded(chats)),
    );
  }

  Future<void> _onDelete(
    ChatDeletedEvent event,
    Emitter<ChatListState> emit,
  ) async {
    emit(ChatListLoading());
    final result = await _deleteChat(chatId: event.chatId);
    result.fold((f) => emit(ChatListError(_mapFailure(f))), (_) async {
      final refreshed = await _getChats();
      refreshed.fold(
        (f) => emit(ChatListError(_mapFailure(f))),
        (chats) => emit(ChatListLoaded(chats)),
      );
    });
  }

  Future<void> _onStartChat(
    ChatStartedEvent event,
    Emitter<ChatListState> emit,
  ) async {
    emit(ChatListLoading());
    final result = await _startChat(userId: event.userId);
    result.fold((f) => emit(ChatListError(_mapFailure(f))), (_) async {
      final refreshed = await _getChats();
      refreshed.fold(
        (f) => emit(ChatListError(_mapFailure(f))),
        (chats) => emit(ChatListLoaded(chats)),
      );
    });
  }

  String _mapFailure(Failure failure) {
    switch (failure) {
      case OfflineFailure():
        return 'Please connect to the internet!';
      case ServerFailure():
        return 'Server Failure!';
      case CacheFailure():
        return 'Cache Failure!';
      default:
        return 'Unexpected Error!';
    }
  }
}
