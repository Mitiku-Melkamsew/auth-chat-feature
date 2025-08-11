import 'package:bloc/bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../domain/usecases/connect_socket.dart';
import '../../../domain/usecases/get_message.dart';
import '../../../domain/usecases/send_message.dart';
import 'chat_room_event.dart';
import 'chat_room_state.dart';

class ChatRoomBloc extends Bloc<ChatRoomEvent, ChatRoomState> {
  final GetMessage _getMessage;
  final SendMessage _sendMessage;
  final ConnectSocket _connectSocket;

  ChatRoomBloc({
    required GetMessage getMessage,
    required SendMessage sendMessage,
    required ConnectSocket connectSocket,
  }) : _getMessage = getMessage,
       _sendMessage = sendMessage,
       _connectSocket = connectSocket,
       super(ChatRoomInitial()) {
    on<ChatRoomStarted>(_onStarted);
    on<ChatRoomRefreshed>(_onRefreshed);
    on<ChatMessageSent>(_onMessageSent);
  }

  Future<void> _onStarted(
    ChatRoomStarted event,
    Emitter<ChatRoomState> emit,
  ) async {
    emit(ChatRoomLoading());
    await _connectSocket();
    final res = await _getMessage(event.chatId);
    res.fold(
      (f) => emit(ChatRoomError(_mapFailure(f))),
      (msgs) => emit(ChatRoomLoaded(msgs)),
    );
  }

  Future<void> _onRefreshed(
    ChatRoomRefreshed event,
    Emitter<ChatRoomState> emit,
  ) async {
    final res = await _getMessage(event.chatId);
    res.fold(
      (f) => emit(ChatRoomError(_mapFailure(f))),
      (msgs) => emit(ChatRoomLoaded(msgs)),
    );
  }

  Future<void> _onMessageSent(
    ChatMessageSent event,
    Emitter<ChatRoomState> emit,
  ) async {
    final result = await _sendMessage(
      content: event.content,
      chatId: event.chatId,
    );
    result.fold((f) => emit(ChatRoomError(_mapFailure(f))), (_) async {
      final res = await _getMessage(event.chatId);
      res.fold(
        (f) => emit(ChatRoomError(_mapFailure(f))),
        (msgs) => emit(ChatRoomLoaded(msgs)),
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
