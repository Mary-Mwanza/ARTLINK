import 'package:art_me/view/screens/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../screens/profile.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white54,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context)
                    .padding
                    .top), // To respect the system's status bar
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: <Widget>[
                ListTile(
                  leading: const CircleAvatar(
                    radius: 13.0,
                    backgroundImage: NetworkImage(
                        'https://example.com/profile-pic.jpg'), // You can replace with dynamic image later
                    backgroundColor: Colors.blue,
                  ),
                  title: const Text('John'),
                  onTap: () {
                    Get.to(const ProfilePage());
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Settings'),
                  onTap: () {
                    Get.to(const SettingsPage());
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.question_mark_outlined),
                  title: const Text('Help'),
                  onTap: () {
                    // do something
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Logout'),
                  onTap: () {
                    // do something
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
