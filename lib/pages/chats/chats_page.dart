import 'package:darwin_chat/pages/chats/chat_detail_page.dart';
import 'package:flutter/cupertino.dart';

/// A simple user model to represent a chat contact.
class User {
  final String name;
  final Color color;

  User(this.name, this.color);

  /// A static list of demo users with Cupertino colors.
  static List<User> users = <User>[
    User('Jack', CupertinoColors.systemGreen),
    User('Lucy', CupertinoColors.activeGreen),
    User('Luna', CupertinoColors.systemGrey),
    User('Oliver', CupertinoColors.activeBlue),
    User('Lily', CupertinoColors.systemYellow),
    User('Milo', CupertinoColors.systemPurple),
    User('Max', CupertinoColors.systemPink),
    User('Kitty', CupertinoColors.systemOrange),
    User('Simba', CupertinoColors.systemRed),
    User('Zoe', CupertinoColors.systemCyan),
    User('Jasper', CupertinoColors.systemIndigo),
    User('Stella', CupertinoColors.systemTeal),
    User('Lola', CupertinoColors.systemBlue),
    User('Halsey', CupertinoColors.systemIndigo),
    User('Taylor', CupertinoColors.systemPurple),
  ];
}

/// The main chat list page.
/// 
/// Demonstrates [CupertinoSliverNavigationBar] for large dynamic titles
/// and [CupertinoListSection] for a native list look.
class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  List<User> _filteredUsers = User.users;
  final TextEditingController _controller = TextEditingController();

  /// Updates the user list based on search input.
  void _updateUserList(String value) {
    if (value.isNotEmpty) {
      _filteredUsers = User.users
          .where(
            (element) =>
                element.name.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    } else {
      _filteredUsers = User.users;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // CupertinoSliverNavigationBar allows for a large title that shrinks on scroll.
        const CupertinoSliverNavigationBar(
          largeTitle: Text("Chats"),
        ),
        
        // A search field that follows iOS design conventions.
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: CupertinoSearchTextField(
              controller: _controller,
              onChanged: _updateUserList,
              onSubmitted: _updateUserList,
              onSuffixTap: () {
                _controller.clear();
                _updateUserList('');
              },
            ),
          ),
        ),
        
        // CupertinoListSection provides a standard iOS-style list.
        // We wrap it in a SliverToBoxAdapter because it's not a sliver itself.
        SliverToBoxAdapter(
          child: CupertinoListSection.insetGrouped(
            children: List.generate(_filteredUsers.length, (index) {
              final user = _filteredUsers[index];
              
              // CupertinoListTile is the native iOS list item (introduced in Flutter 3.7).
              return CupertinoListTile(
                onTap: () {
                  // Navigating to the detail page.
                  // Since this is inside a [CupertinoTabView], it stays within the tab's stack.
                  Navigator.of(context).push(
                    CupertinoPageRoute(
                      builder: (context) => ChatDetailPage(userName: user.name),
                    ),
                  );
                },
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: user.color,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    user.name[0],
                    style: const TextStyle(color: CupertinoColors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(user.name),
                subtitle: const Text("Hello, how are you?"),
                trailing: const Icon(CupertinoIcons.chevron_forward, size: 14),
              );
            }),
          ),
        ),
      ],
    );
  }
}
