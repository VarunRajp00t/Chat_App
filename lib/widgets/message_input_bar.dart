import 'package:flutter/material.dart';

class MessageInputBar extends StatelessWidget {
  const MessageInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30.0),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, offset: Offset(0, 1), blurRadius: 1.0),
                  ],
                ),
                child: const Row(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Icon(Icons.sentiment_satisfied_alt, color: Colors.grey),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.0),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Message',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    Icon(Icons.attach_file, color: Colors.grey),
                    SizedBox(width: 8.0),
                    Icon(Icons.camera_alt, color: Colors.grey),
                    SizedBox(width: 10.0),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8.0),
            // Send/Mic Button
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                shape: BoxShape.circle,
              ),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(
                  Icons.mic,
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
