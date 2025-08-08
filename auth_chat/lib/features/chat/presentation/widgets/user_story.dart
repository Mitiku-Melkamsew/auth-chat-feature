import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class UserStory extends StatelessWidget {
  const UserStory({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24.55,
      backgroundColor: Colors.amber,
      backgroundImage: AssetImage('assets/images/smiley.png'),
    );
    ;
  }
}