import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/message.dart';
import 'chat_model.dart';

class MessageModel extends Message {
  const MessageModel({
    required super.id,
    required super.sender,
    required super.chat,
    required super.content,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    final MessageModel messageModel = MessageModel(
      id: json['id'] ?? json['_id'],
      sender: UserModel.fromJson(json['sender']),
      chat: ChatModel.fromJson(json['chat']),
      content: json['content'],
    );
    return messageModel;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender': (sender as UserModel).toJson(),
      'chat': (chat as ChatModel).toJson(),
      'content': content,
    };
  }
}
