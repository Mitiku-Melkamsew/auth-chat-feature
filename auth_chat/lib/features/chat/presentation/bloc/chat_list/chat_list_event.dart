import 'package:equatable/equatable.dart';

abstract class ChatListEvent extends Equatable {
  const ChatListEvent();
  @override
  List<Object?> get props => [];
}

class ChatListRequested extends ChatListEvent {
  const ChatListRequested();
}

class ChatListRefreshed extends ChatListEvent {
  const ChatListRefreshed();
}

class ChatDeletedEvent extends ChatListEvent {
  final String chatId;
  const ChatDeletedEvent(this.chatId);

  @override
  List<Object?> get props => [chatId];
}

class ChatStartedEvent extends ChatListEvent {
  final String userId;
  const ChatStartedEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}
