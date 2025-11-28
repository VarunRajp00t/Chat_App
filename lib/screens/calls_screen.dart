import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  final List<Map<String, dynamic>> callHistory = const [
    {'name': 'George K.', 'time': 'Today, 2:15 PM', 'avatar': 'https://i.pravatar.cc/150?img=8', 'callType': 'incoming', 'isMissed': true},
    {'name': 'Hannah M.', 'time': 'Yesterday, 6:00 PM', 'avatar': 'https://i.pravatar.cc/150?img=9', 'callType': 'outgoing', 'isMissed': false},
    {'name': 'Ian T.', 'time': 'November 25, 10:00 AM', 'avatar': 'https://i.pravatar.cc/150?img=10', 'callType': 'incoming', 'isMissed': false},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: callHistory.length,
      itemBuilder: (context, index) {
        final call = callHistory[index];
        final callColor = call['isMissed'] ? Colors.red : Theme.of(context).primaryColor;

        return Column(
          children: <Widget>[
            ListTile(
              leading: CircleAvatar(
                foregroundColor: Theme.of(context).primaryColor,
                backgroundColor: Colors.grey,
                backgroundImage: NetworkImage(call['avatar'] as String),
              ),
              title: Text(call['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Row(
                children: <Widget>[
                  Icon(
                    call['callType'] == 'incoming' ? Icons.call_received : Icons.call_made,
                    size: 18.0,
                    color: callColor,
                  ),
                  const SizedBox(width: 6.0),
                  Text(call['time'] as String, style: TextStyle(color: callColor)),
                ],
              ),
              trailing: Icon(
                Icons.call,
                size: 25.0,
                color: Theme.of(context).primaryColor,
              ),
              onTap: () {},
            ),
            const Divider(height: 10.0, indent: 80.0),
          ],
        );
      },
    );
  }
}
