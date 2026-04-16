import 'package:flutter/cupertino.dart';

/// A page that displays a list of contacts using Cupertino-style widgets.
/// 
/// Demonstrates the use of [CupertinoListSection] and [CupertinoListTile].
class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // CupertinoPageScaffold provides the basic iOS-style page structure.
    return CupertinoPageScaffold(
      // CupertinoNavigationBar is the familiar bar at the top of iOS apps.
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Contacts'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // CupertinoListSection mimics the grouped list look of iOS settings or contacts.
              CupertinoListSection.insetGrouped(
                header: Text('FAVORITES'),
                children: [
                  CupertinoListTile(
                    title: Text('Jack'),
                    subtitle: Text('Mobile'),
                    leading: CupertinoAvatar(
                      backgroundColor: CupertinoColors.systemGreen,
                      child: Text('J'),
                    ),
                    trailing: Icon(CupertinoIcons.star_fill, color: CupertinoColors.systemYellow, size: 16),
                  ),
                  CupertinoListTile(
                    title: Text('Lucy'),
                    subtitle: Text('Work'),
                    leading: CupertinoAvatar(
                      backgroundColor: CupertinoColors.systemIndigo,
                      child: Text('L'),
                    ),
                  ),
                ],
              ),
              
              CupertinoListSection.insetGrouped(
                header: Text('A'),
                children: [
                  CupertinoListTile(
                    title: Text('Alice'),
                    leading: CupertinoAvatar(
                      backgroundColor: CupertinoColors.systemBlue,
                      child: Text('A'),
                    ),
                  ),
                  CupertinoListTile(
                    title: Text('Arthur'),
                    leading: CupertinoAvatar(
                      backgroundColor: CupertinoColors.systemOrange,
                      child: Text('A'),
                    ),
                  ),
                ],
              ),
              
              CupertinoListSection.insetGrouped(
                header: Text('B'),
                children: [
                  CupertinoListTile(
                    title: Text('Bob'),
                    leading: CupertinoAvatar(
                      backgroundColor: CupertinoColors.systemPink,
                      child: Text('B'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A simple helper widget to display a circular avatar with a native iOS feel.
class CupertinoAvatar extends StatelessWidget {
  final Color backgroundColor;
  final Widget child;

  const CupertinoAvatar({
    super.key,
    required this.backgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: DefaultTextStyle(
        style: const TextStyle(color: CupertinoColors.white, fontWeight: FontWeight.bold),
        child: child,
      ),
    );
  }
}
