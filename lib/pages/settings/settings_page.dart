import 'package:darwin_chat/theme_controller.dart';
import 'package:flutter/cupertino.dart';

/// The settings page of the application.
/// 
/// Demonstrates [CupertinoFormSection] for grouped inputs
/// and integration with [ThemeController] for theme switching.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  DateTime date = DateTime(2022, 4, 1);
  bool chatBackup = true;

  void _showDialog(Widget child) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 300,
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Settings'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // CupertinoFormSection mimics the appearance of iOS settings forms.
              CupertinoFormSection.insetGrouped(
                header: const Text('ACCOUNT DETAILS'),
                children: [
                  CupertinoFormRow(
                    prefix: const Text('Name'),
                    child: CupertinoTextFormFieldRow(
                      placeholder: "Username",
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  const CupertinoFormRow(
                    prefix: Text("Email"),
                    child: Text('pinkesh.earth@gmail.com'),
                  ),
                ],
              ),
              
              CupertinoFormSection.insetGrouped(
                header: const Text('PREFERENCES'),
                children: [
                  // Integrated Theme Toggle
                  ValueListenableBuilder<Brightness>(
                    valueListenable: ThemeController.instance.brightness,
                    builder: (context, brightness, child) {
                      return CupertinoFormRow(
                        prefix: const Text('Dark Mode'),
                        child: CupertinoSwitch(
                          value: brightness == Brightness.dark,
                          onChanged: (value) {
                            ThemeController.instance.toggleTheme();
                          },
                        ),
                      );
                    },
                  ),
                  CupertinoFormRow(
                    prefix: const Text('Chat Backup'),
                    child: CupertinoSwitch(
                      value: chatBackup,
                      onChanged: (value) {
                        setState(() {
                          chatBackup = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              
              CupertinoListSection.insetGrouped(
                header: const Text('ACTIONS'),
                children: [
                   CupertinoListTile(
                    title: const Text('Chat Wallpaper'),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () {
                      showCupertinoModalPopup<void>(
                        context: context,
                        builder: (BuildContext context) => CupertinoActionSheet(
                          title: const Text('Set Wallpaper Theme'),
                          actions: <CupertinoActionSheetAction>[
                            CupertinoActionSheetAction(
                              child: const Text('Dark'),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            CupertinoActionSheetAction(
                              child: const Text('Light'),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            )
                          ],
                          cancelButton: CupertinoActionSheetAction(
                            isDefaultAction: true,
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('Cancel'),
                          ),
                        ),
                      );
                    },
                  ),
                  CupertinoListTile(
                    title: const Text('Birthday'),
                    trailing: Text(
                      '${date.month}-${date.day}-${date.year}',
                      style: const TextStyle(color: CupertinoColors.inactiveGray),
                    ),
                    onTap: () => _showDialog(
                      CupertinoDatePicker(
                        backgroundColor: CupertinoColors.systemBackground.resolveFrom(context),
                        initialDateTime: date,
                        mode: CupertinoDatePickerMode.date,
                        use24hFormat: true,
                        onDateTimeChanged: (DateTime newDate) {
                          setState(() => date = newDate);
                        },
                      ),
                    ),
                  ),
                  CupertinoListTile(
                    title: const Text('Delete All Chats', style: TextStyle(color: CupertinoColors.destructiveRed)),
                    onTap: () {
                      showCupertinoDialog<void>(
                        context: context,
                        builder: (BuildContext context) => CupertinoAlertDialog(
                          title: const Text('Delete chat'),
                          content: const Text('Proceed with deleting chat?'),
                          actions: <CupertinoDialogAction>[
                            CupertinoDialogAction(
                              child: const Text('No'),
                              onPressed: () => Navigator.pop(context),
                            ),
                            CupertinoDialogAction(
                              isDestructiveAction: true,
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Yes'),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              Center(
                child: CupertinoButton.filled(
                  onPressed: () {},
                  child: const Text('Save Settings'),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}