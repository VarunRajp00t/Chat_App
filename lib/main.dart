import 'package:chat_app/screens/calls_screen.dart';
import 'package:chat_app/screens/chats_screen.dart';
import 'package:chat_app/screens/status_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp UI Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Primary color, used for the app bar and tabs
        primaryColor: const Color(0xff075E54),
        // Define the color scheme
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.teal,
        ).copyWith(
          secondary: const Color(0xff25D366), // Accent color for FAB
        ),
      ),
      home: const WhatsAppHome(),
    );
  }
}

// ====================================================================
// 2. WHATSAPP HOME SCREEN (TAB STRUCTURE)
// ====================================================================

class WhatsAppHome extends StatefulWidget {
  const WhatsAppHome({super.key});

  @override
  State<WhatsAppHome> createState() => _WhatsAppHomeState();
}

class _WhatsAppHomeState extends State<WhatsAppHome> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Initialize TabController with 4 tabs (Camera, Chats, Status, Calls)
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
    _tabController.addListener(_handleTabIndex);
  }

  void _handleTabIndex() {
    setState(() {});
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabIndex);
    _tabController.dispose();
    super.dispose();
  }

  IconData _getFabIcon() {
    switch (_tabController.index) {
      case 1: // Chats
        return Icons.message;
      case 2: // Status
        return Icons.camera_alt;
      case 3: // Calls
        return Icons.call;
      default:
        return Icons.message;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine the color of the AppBar (using primaryColor)
    final appBarColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('WhatsApp'),
        backgroundColor: appBarColor,
        elevation: 0.7,
        actions: const <Widget>[
          Icon(Icons.search),
          SizedBox(width: 10.0),
          Icon(Icons.more_vert),
          SizedBox(width: 10.0),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const <Widget>[
            Tab(icon: Icon(Icons.camera_alt)),
            Tab(text: "CHATS"),
            Tab(text: "STATUS"),
            Tab(text: "CALLS"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const <Widget>[
          Center(child: Text("Camera Screen")),
          ChatsScreen(),
          StatusScreen(),
          CallsScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        onPressed: () {},
        child: Icon(
          _getFabIcon(),
          color: Colors.white,
        ),
      ),
    );
  }
}