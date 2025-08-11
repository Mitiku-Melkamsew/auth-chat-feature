import 'package:equatable/equatable.dart';

import '../../../auth/domain/entities/user.dart';
import 'chat.dart';

class Message extends Equatable {
  final String id;
  final User sender;
  final Chat chat;
  final String content;

  const Message({
    required this.id,
    required this.sender,
    required this.chat,
    required this.content,
  });

  @override
  List<Object?> get props => [id, chat.id];
}
