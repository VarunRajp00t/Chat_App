import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  final List<Map<String, String>> recentUpdates = const [
    {'name': 'Charlie P.', 'time': '5 minutes ago', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'time': '1 hour ago', 'avatar': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Charlie P.', 'time': '5 minutes ago', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'time': '1 hour ago', 'avatar': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Charlie P.', 'time': '5 minutes ago', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'time': '1 hour ago', 'avatar': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Charlie P.', 'time': '5 minutes ago', 'avatar': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Dana R.', 'time': '1 hour ago', 'avatar': 'https://i.pravatar.cc/150?img=5'},

  ];

  final List<Map<String, String>> viewedUpdates = const [
    {'name': 'Ethan H.', 'time': 'Yesterday, 11:30 PM', 'avatar': 'https://i.pravatar.cc/150?img=6'},
    {'name': 'Fiona L.', 'time': 'Yesterday, 8:00 PM', 'avatar': 'https://i.pravatar.cc/150?img=7'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[
        // --- My Status Section ---
        ListTile(
          leading: Stack(
            children: <Widget>[
              const CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
              ),
              Positioned(
                bottom: 0.0,
                right: 0.0,
                child: Container(
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 15.0),
                ),
              ),
            ],
          ),
          title: const Text('My status', style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('Tap to add status update'),
          onTap: () {},
        ),

        // --- Recent Updates Header ---
        Container(
          height: 30.0,
          color: Colors.grey.shade200,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5.0),
          alignment: Alignment.centerLeft,
          child: const Text('Recent updates', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.0, color: Color(0xff075E54))),
        ),

        // --- Recent Updates List ---
        ...recentUpdates.map((status) {
          return StatusTile(
            name: status['name']!, time: status['time']!, avatar: status['avatar']!, hasNewStatus: true,
          );
        }).toList(),

        // --- Viewed Updates Header ---
        Container(
          height: 30.0,
          color: Colors.grey.shade200,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5.0),
          alignment: Alignment.centerLeft,
          child: const Text('Viewed updates', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.0, color: Color(0xff075E54))),
        ),

        // --- Viewed Updates List ---
        ...viewedUpdates.map((status) {
          return StatusTile(
            name: status['name']!, time: status['time']!, avatar: status['avatar']!, hasNewStatus: false,
          );
        }).toList(),
      ],
    );
  }
}

// --- Custom Widget for Status Item ---
class StatusTile extends StatelessWidget {
  final String name;
  final String time;
  final String avatar;
  final bool hasNewStatus;

  const StatusTile({
    super.key,
    required this.name,
    required this.time,
    required this.avatar,
    this.hasNewStatus = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          border: Border.all(
            color: hasNewStatus ? Theme.of(context).colorScheme.secondary : Colors.grey.shade400,
            width: hasNewStatus ? 3.0 : 1.5,
          ),
          shape: BoxShape.circle,
        ),
        child: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(avatar),
        ),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(time),
      onTap: () {},
    );
  }
}

