import 'package:flutter/material.dart';
import '../widgets/user_story.dart';
import 'chat_room_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = [
      _ChatItem(
        'Alex Linderson',
        'How are you today?',
        'assets/images/u1.png',
        2,
      ),
      _ChatItem(
        'Team Align',
        "Don't miss to attend the meeting.",
        'assets/images/u2.png',
        4,
      ),
      _ChatItem(
        'John Abraham',
        'Hey! Can you join the meeting?',
        'assets/images/u3.png',
        0,
      ),
      _ChatItem(
        'Sabila Sayma',
        'How are you today?',
        'assets/images/u1.png',
        0,
      ),
      _ChatItem('John Borino', 'Have a good day', 'assets/images/u2.png', 0),
      _ChatItem('Angel Dayna', 'How are you today?', 'assets/images/u3.png', 0),
    ];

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
                        color: Colors.white.withOpacity(.2),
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
                child: ListView.separated(
                  padding: const EdgeInsets.only(top: 12, bottom: 12),
                  itemBuilder: (_, i) {
                    final c = chats[i];
                    return ListTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ChatRoomPage(name: c.name, image: c.image),
                        ),
                      ),
                      leading: Stack(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(c.image),
                            radius: 26,
                          ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      title: Text(
                        c.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        c.lastMessage,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            '2 min ago',
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          if (c.unread > 0)
                            Container(
                              margin: const EdgeInsets.only(top: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: const BoxDecoration(
                                color: Color(0xFF3F8DFD),
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                c.unread.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_, __) =>
                      const Divider(indent: 88, height: 0),
                  itemCount: chats.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatItem {
  final String name;
  final String lastMessage;
  final String image;
  final int unread;
  _ChatItem(this.name, this.lastMessage, this.image, this.unread);
}
