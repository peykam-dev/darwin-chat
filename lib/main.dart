import 'package:darwin_chat/pages/chats/chats_page.dart';
import 'package:darwin_chat/pages/contacts/contacts_page.dart';
import 'package:darwin_chat/pages/settings/settings_page.dart';
import 'package:darwin_chat/theme_controller.dart';
import 'package:flutter/cupertino.dart';

void main() {
  // Ensure Flutter bindings are initialized before running the app.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

/// The root widget of the application.
/// 
/// [CupertinoApp] is the iOS equivalent of Material's [MaterialApp].
/// It provides common iOS-style UI behaviors and themes.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder listens to the ThemeController's brightness changes
    // and rebuilds the CupertinoApp when the theme is toggled.
    return ValueListenableBuilder<Brightness>(
      valueListenable: ThemeController.instance.brightness,
      builder: (context, brightness, child) {
        return CupertinoApp(
          title: 'Darwin Chat',
          debugShowCheckedModeBanner: false,
          
          // CupertinoThemeData defines the global styles for Cupertino widgets.
          // Setting the brightness here automatically updates colors for multiple widgets.
          theme: CupertinoThemeData(
            brightness: brightness,
            primaryColor: CupertinoColors.activeBlue,
          ),
          
          home: const HomePage(),
        );
      },
    );
  }
}

/// The main scaffold for the application, featuring a bottom tab bar.
/// 
/// [CupertinoTabScaffold] is the iOS-style implementation of a tabbed interface.
/// It works together with [CupertinoTabBar] and [CupertinoTabView].
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      // The bar at the bottom of the screen.
      tabBar: CupertinoTabBar(
        items: const [
          BottomNavigationBarItem(
            label: "Chats",
            icon: Icon(CupertinoIcons.chat_bubble_2),
            activeIcon: Icon(CupertinoIcons.chat_bubble_2_fill),
          ),
          BottomNavigationBarItem(
            label: "Contacts",
            icon: Icon(CupertinoIcons.person_2),
            activeIcon: Icon(CupertinoIcons.person_2_fill),
          ),
          BottomNavigationBarItem(
            label: "Settings",
            icon: Icon(CupertinoIcons.settings),
            activeIcon: Icon(CupertinoIcons.settings),
          ),
        ],
      ),
      
      // tabBuilder determines which view to show for each tab index.
      tabBuilder: (context, index) {
        // CupertinoTabView provides each tab with its own navigation stack.
        // This means navigating in one tab doesn't affect the other tabs' state.
        return CupertinoTabView(
          builder: (context) {
            switch (index) {
              case 0:
                return const ChatsPage();
              case 1:
                return const ContactsPage();
              case 2:
                return const SettingsPage();
              default:
                return const Center(child: Text("Unknown Tab"));
            }
          },
        );
      },
    );
  }
}
