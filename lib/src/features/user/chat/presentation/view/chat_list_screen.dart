part of '../imports/view_imports.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFFBFBFB),
      body: SafeArea(bottom: false, child: _ChatListBody()),
    );
  }
}
