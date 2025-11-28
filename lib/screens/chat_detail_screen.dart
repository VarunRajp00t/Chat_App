import 'package:flutter/material.dart';

import '../widgets/message_bubble.dart';
import '../widgets/message_input_bar.dart';

class ChatDetailScreen extends StatelessWidget {
  final String userName;

  const ChatDetailScreen({super.key, required this.userName});

  final List<Map<String, dynamic>> messages = const [
    {'text': 'Hello, how are you?', 'isMe': false, 'time': '10:00 AM'},
    {'text': 'I\'m doing great, thanks!', 'isMe': true, 'time': '10:01 AM'},
    {'text': 'We should plan a trip soon.', 'isMe': false, 'time': '10:05 AM'},
    {'text': 'Definitely! When works for you?', 'isMe': true, 'time': '10:06 AM'},
    {'text': 'I\'m flexible, how about next month?', 'isMe': false, 'time': '10:07 AM'},
    {'text': 'Sounds good!', 'isMe': true, 'time': '10:07 AM'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        titleSpacing: 0.0,
        title: Row(
          children: <Widget>[
            const CircleAvatar(
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
            const SizedBox(width: 10.0),
            Text(userName),
          ],
        ),
        actions: const <Widget>[
          Icon(Icons.videocam),
          SizedBox(width: 10.0),
          Icon(Icons.call),
          SizedBox(width: 10.0),
          Icon(Icons.more_vert),
          SizedBox(width: 10.0),
        ],
      ),
      body: Container(
        // Placeholder for a chat wallpaper background (you need to add this image path)
        decoration: const BoxDecoration(
          color: Color(0xffECE5DD),
        ),
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView.builder(
                reverse: true, // Start scrolling from the bottom
                padding: const EdgeInsets.all(10.0),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[messages.length - 1 - index];
                  return MessageBubble(
                    text: message['text'] as String,
                    isMe: message['isMe'] as bool,
                    time: message['time'] as String,
                  );
                },
              ),
            ),
            const MessageInputBar(),
          ],
        ),
      ),
    );
  }
}