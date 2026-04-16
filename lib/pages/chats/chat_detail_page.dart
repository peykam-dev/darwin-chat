import 'package:flutter/cupertino.dart';

/// A detailed view for a single chat conversation.
/// 
/// This page demonstrates [CupertinoNavigationBar] with a back button
/// and custom chat bubble styling using native Cupertino colors.
class ChatDetailPage extends StatelessWidget {
  final String userName;

  const ChatDetailPage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // The navigation bar shows the name of the person we are chatting with.
      navigationBar: CupertinoNavigationBar(
        middle: Text(userName),
        // The back button is automatically provided when we navigate from a previous page
        // because we are using [CupertinoTabView].
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _ChatBubble(
                    message: "Hey! How's it going?",
                    isMe: false,
                    time: "10:00 AM",
                  ),
                  _ChatBubble(
                    message: "I'm doing great! Just learning some Cupertino widgets.",
                    isMe: true,
                    time: "10:01 AM",
                  ),
                  _ChatBubble(
                    message: "That's awesome! Flutter is great for iOS-style apps.",
                    isMe: false,
                    time: "10:02 AM",
                  ),
                  _ChatBubble(
                    message: "Yeah, the widgets look so native.",
                    isMe: true,
                    time: "10:05 AM",
                  ),
                ],
              ),
            ),
            
            // A simple message input bar mimicking iOS iMessage.
            _MessageInputBar(),
          ],
        ),
      ),
    );
  }
}

/// A custom widget to display a chat bubble with iOS aesthetics.
class _ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final String time;

  const _ChatBubble({
    required this.message,
    required this.isMe,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              // Using resolveFrom ensures the bubble color adapts correctly.
              color: isMe 
                  ? CupertinoColors.activeBlue.resolveFrom(context) 
                  : CupertinoColors.systemGrey5.resolveFrom(context),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: Radius.circular(isMe ? 18 : 0),
                bottomRight: Radius.circular(isMe ? 0 : 18),
              ),
            ),
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
            child: Text(
              message,
              style: TextStyle(
                color: isMe 
                    ? CupertinoColors.white 
                    : CupertinoColors.label.resolveFrom(context),
                fontSize: 16,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, left: 4, right: 4),
            child: Text(
              time,
              style: TextStyle(
                fontSize: 10,
                color: CupertinoColors.systemGrey.resolveFrom(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

}

/// A simplified message input bar with a Cupertino look.
class _MessageInputBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        // Using resolveFrom ensures the color adapts to Light/Dark mode.
        color: CupertinoColors.systemBackground.resolveFrom(context),
        border: Border(
          top: BorderSide(
            color: CupertinoColors.separator.resolveFrom(context),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          const Icon(CupertinoIcons.plus, color: CupertinoColors.activeBlue),
          const SizedBox(width: 12),
          Expanded(
            child: CupertinoTextField(
              placeholder: 'iMessage',
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: CupertinoColors.separator.resolveFrom(context),
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              // Ensuring the text color also adapts.
              style: TextStyle(
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Icon(CupertinoIcons.mic_fill, color: CupertinoColors.activeBlue),
        ],
      ),
    );
  }
}

