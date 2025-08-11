import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection_container.dart' as di;
import '../bloc/chat_list/chat_list_bloc.dart';
import '../bloc/chat_list/chat_list_event.dart';
import '../bloc/chat_list/chat_list_state.dart';
import '../bloc/chat_room/chat_room_bloc.dart';
import '../widgets/user_story.dart';
import 'chat_room_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3F8DFD),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: Color(0x33FFFFFF),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.white),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Search',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage('assets/images/u1.png'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const StoriesBar(),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: BlocBuilder<ChatListBloc, ChatListState>(
                  builder: (context, state) {
                    if (state is ChatListInitial) {
                      context.read<ChatListBloc>().add(
                        const ChatListRequested(),
                      );
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is ChatListLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is ChatListError) {
                      return Center(child: Text(state.message));
                    }
                    if (state is ChatListLoaded) {
                      final chats = state.chats;
                      if (chats.isEmpty) {
                        return const Center(child: Text('No chats yet'));
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.only(top: 12, bottom: 12),
                        itemBuilder: (_, i) {
                          final c = chats[i];
                          final name = c.user2.name;
                          final image = 'assets/images/u1.png';
                          return ListTile(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider<ChatRoomBloc>(
                                  create: (_) => di.sl<ChatRoomBloc>(),
                                  child: ChatRoomPage(
                                    chatId: c.id,
                                    name: name,
                                    image: image,
                                  ),
                                ),
                              ),
                            ),
                            leading: CircleAvatar(
                              backgroundImage: AssetImage(image),
                              radius: 26,
                            ),
                            title: Text(
                              name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: const Text(
                              '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Text(
                              '',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (_, __) =>
                            const Divider(indent: 88, height: 0),
                        itemCount: chats.length,
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

