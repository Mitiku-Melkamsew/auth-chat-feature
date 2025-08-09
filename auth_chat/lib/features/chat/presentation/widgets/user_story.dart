import 'package:flutter/material.dart';

/// A single user story avatar with name underneath.
class UserStory extends StatelessWidget {
  final String image;
  final String name;
  final bool isMe;
  const UserStory({
    super.key,
    required this.image,
    required this.name,
    this.isMe = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isMe
                      ? const LinearGradient(
                          colors: [Color(0xFF3F8DFD), Color(0xFF6CA8FF)],
                        )
                      : const LinearGradient(
                          colors: [Color(0xFFE0E0E0), Color(0xFFF5F5F5)],
                        ),
                ),
                padding: const EdgeInsets.all(3),
                child: CircleAvatar(backgroundImage: AssetImage(image)),
              ),
              if (isMe)
                Container(
                  height: 18,
                  width: 18,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 16,
                    color: Color(0xFF3F8DFD),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

/// Horizontal list of stories used at top of chat list.
class StoriesBar extends StatelessWidget {
  const StoriesBar({super.key});

  static final _stories = [
    const UserStory(
      image: 'assets/images/u1.png',
      name: 'My status',
      isMe: true,
    ),
    const UserStory(image: 'assets/images/u2.png', name: 'Adil'),
    const UserStory(image: 'assets/images/u3.png', name: 'Marina'),
    const UserStory(image: 'assets/images/u1.png', name: 'Dean'),
    const UserStory(image: 'assets/images/u2.png', name: 'Max'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => _stories[i],
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: _stories.length,
      ),
    );
  }
}
