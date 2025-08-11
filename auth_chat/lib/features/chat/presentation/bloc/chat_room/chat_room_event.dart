import 'package:equatable/equatable.dart';

abstract class ChatRoomEvent extends Equatable {
  const ChatRoomEvent();
  @override
  List<Object?> get props => [];
}

class ChatRoomStarted extends ChatRoomEvent {
  final String chatId;
  const ChatRoomStarted(this.chatId);
  @override
  List<Object?> get props => [chatId];
}

class ChatMessageSent extends ChatRoomEvent {
  final String chatId;
  final String content;
  const ChatMessageSent({required this.chatId, required this.content});
  @override
  List<Object?> get props => [chatId, content];
}

class ChatRoomRefreshed extends ChatRoomEvent {
  final String chatId;
  const ChatRoomRefreshed(this.chatId);
  @override
  List<Object?> get props => [chatId];
}
