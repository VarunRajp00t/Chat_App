import 'package:flutter/material.dart';

import 'chat_detail_screen.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  final List<Map<String, String>> chatData = const [
    {'name': 'Alice Johnson', 'message': 'Hey, are you free this weekend?', 'time': '10:30 AM', 'avatar': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Bob Smith', 'message': 'I finished the report.', 'time': '9:15 AM', 'avatar': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Charlie P.', 'message': 'See you later!', 'time': 'Yesterday', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'message': 'Okay, sounds good.', 'time': '11/20/25', 'avatar': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Alice Johnson', 'message': 'Hey, are you free this weekend?', 'time': '10:30 AM', 'avatar': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Bob Smith', 'message': 'I finished the report.', 'time': '9:15 AM', 'avatar': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Charlie P.', 'message': 'See you later!', 'time': 'Yesterday', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'message': 'Okay, sounds good.', 'time': '11/20/25', 'avatar': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Alice Johnson', 'message': 'Hey, are you free this weekend?', 'time': '10:30 AM', 'avatar': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Bob Smith', 'message': 'I finished the report.', 'time': '9:15 AM', 'avatar': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Charlie P.', 'message': 'See you later!', 'time': 'Yesterday', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'message': 'Okay, sounds good.', 'time': '11/20/25', 'avatar': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Alice Johnson', 'message': 'Hey, are you free this weekend?', 'time': '10:30 AM', 'avatar': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Bob Smith', 'message': 'I finished the report.', 'time': '9:15 AM', 'avatar': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Charlie P.', 'message': 'See you later!', 'time': 'Yesterday', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'message': 'Okay, sounds good.', 'time': '11/20/25', 'avatar': 'https://i.pravatar.cc/150?img=5'},


  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chatData.length,
      itemBuilder: (context, index) {
        final chat = chatData[index];
        return Column(
          children: <Widget>[
            ListTile(
              leading: CircleAvatar(
                foregroundColor: Theme.of(context).primaryColor,
                backgroundColor: Colors.grey,
                backgroundImage: NetworkImage(chat['avatar']!),
              ),
              title: Text(chat['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(chat['message']!, maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: Text(chat['time']!, style: const TextStyle(color: Colors.grey, fontSize: 12.0)),
              onTap: () {
                // Navigate to the Chat Detail Screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatDetailScreen(userName: chat['name']!),
                  ),
                );
              },
            ),
            const Divider(height: 10.0, indent: 80.0),
          ],
        );
      },
    );
  }
}