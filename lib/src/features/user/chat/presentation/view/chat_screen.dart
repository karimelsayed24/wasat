part of '../imports/view_imports.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, this.source = ChatSource.chatList});

  final ChatSource source;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: SafeArea(bottom: false, child: _ChatBody(source: source)),
    );
  }
}
