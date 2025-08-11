// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
// ignore: library_prefixes
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../../core/constants/constants.dart';
import '../../../../core/error/exception.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../domain/entities/chat.dart';
import '../../domain/entities/message.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<Chat>> getChats();
  Future<Chat> getChat({required String chatId});
  Future<Chat> startChat({required String userId});
  Future<void> deleteChat({required String chatId});
  Future<List<Message>> getMessages({required String chatId});

  Future<void> connect();
  Future<void> sendMessage({required String content, required String chatId});
  Stream<Message> getMessageStream();
  void disconnect();
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;
  final http.Client client;
  IO.Socket? _socket;
  final chatUrl = '$baseUrl/api/v3/chats';
  final _messageStreamController = StreamController<Message>.broadcast();

  ChatRemoteDataSourceImpl({
    required this.authLocalDataSource,
    required this.client,
  });

  Future<Map<String, String>> _getHeaders() async {
    final token = await authLocalDataSource.getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'bearer $token',
    };
  }

  @override
  Future<List<Chat>> getChats() async {
    final response = await client.get(
      Uri.parse(chatUrl),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      print('requested');
      final List<dynamic> data = json.decode(response.body)['data'];
      return data.map((json) => ChatModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Chat> getChat({required String chatId}) async {
    final response = await client.get(
      Uri.parse('$chatUrl/$chatId'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      return ChatModel.fromJson(json.decode(response.body)['data']);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Chat> startChat({required String userId}) async {
    final response = await client.post(
      Uri.parse(chatUrl),
      headers: await _getHeaders(),
      body: json.encode({'userId': userId}),
    );

    if (response.statusCode == 201) {
      return ChatModel.fromJson(json.decode(response.body)['data']);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> deleteChat({required String chatId}) async {
    final response = await client.delete(
      Uri.parse('$chatUrl/$chatId'),
      headers: await _getHeaders(),
    );

    if (response.statusCode != 200) {
      throw ServerException();
    }
  }

  @override
  Future<List<Message>> getMessages({required String chatId}) async {
    final response = await client.get(
      Uri.parse('$chatUrl/$chatId/messages'),
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['data'];
      return data.map((json) => MessageModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }
  
  // socket.io
  final String socketUrl = baseUrl;
  @override
  Future<void> connect() async {
    if (_socket?.connected == true) return; // Already connected

    try {
      final token = await authLocalDataSource.getToken();
      _socket = IO.io(
        socketUrl,
        IO.OptionBuilder()
            .setTransports(['websocket'])
            .setAuth({'token': token})
            .enableAutoConnect()
            .build(),
      );

      _socket!.onConnect((_) => print('Socket connected'));
      _socket!.onDisconnect((_) => print('Socket disconnected'));

      _socket!.on('message:received', (data) {
        try {
          final message = MessageModel.fromJson(data);
          _messageStreamController.add(message);
        } catch (e) {
          print('Error parsing received message: $e');
        }
      });
    _socket!.on('message:delivered', (data) {
        try {
          final message = MessageModel.fromJson(data);
          _messageStreamController.add(message);
        } catch (e) {
          print('Error parsing received message: $e');
        }
      });
     
    } catch (e) {
      print('Failed to get token for socket connection: $e');
      throw CacheException();
    }
  }

  @override
  Future<void> sendMessage({required String content, required String chatId}) async {
    if (_socket?.connected == true) {
      _socket!.emit('message:send', {
        'chatId': chatId,
        'content': content,
        'type': 'text',
      });

    } else {
      // Optionally handle the case where the socket is not connected
      print('Cannot send message, socket is not connected.');
    }
    return;
  }

  @override
  Stream<Message> getMessageStream() {
    return _messageStreamController.stream;
  }

  @override
  void disconnect() {
    _socket?.disconnect();
    _messageStreamController.close();
  }
}
