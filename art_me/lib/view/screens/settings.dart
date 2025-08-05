// import 'package:arts/controller/cart_controller2.dart';
// import 'package:arts/controller/routes.dart';

// import 'package:arts/view/widgets/bottom.dart';
// import 'package:arts/view/widgets/cart.dart';
// import 'package:arts/view/widgets/category.dart';
// import 'package:arts/view/widgets/mybutton.dart';
// import 'package:arts/view/widgets/mylist.dart';
import 'package:art_me/view/screens/appsettings.dart';
import 'package:art_me/view/screens/privacy.dart';
import 'package:art_me/view/screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/bottomnavigator.dart';
import 'notifications.dart';

// import '../../controller/category_controller.dart';
// import '../../controller/productcontroller.dart';
// import '../../controller/wish_controller2.dart';
// import '../widgets/custom_drawer.dart';
// import '../widgets/wish.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // productController.loadProducts();
    // buttonController.loadButton();
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.grey[100],
            appBar: AppBar(
              backgroundColor: const Color.fromARGB(255, 118, 118, 118),
            ),
            body: ListView(children: [
              const SettingsSection(
                title: 'Profile Settings',
                tiles: [
                  SettingsTile(title: 'Profile Picture', page: ProfilePage()),
                  SettingsTile(title: 'Username', page: ProfilePage()),
                  SettingsTile(title: 'Email', page: ProfilePage()),
                  SettingsTile(title: 'Password', page: ProfilePage()),
                ],
              ),
              
              SettingsSection(
                title: 'Notifications',
                tiles: [
                  SettingsTile(
                      title: 'Notification Preferences',
                      page: NotificationsPage()),
                  SettingsTile(
                      title: 'Notification Sound', page: NotificationsPage()),
                  SettingsTile(
                      title: 'Do Not Disturb', page: NotificationsPage()),
                ],
              ),
              const SettingsSection(
                title: 'Privacy & Security',
                tiles: [
                  SettingsTile(
                      title: 'Two-Factor Authentication', page: PrivacyPage()),
                  SettingsTile(title: 'Login History', page: PrivacyPage()),
                  SettingsTile(title: 'App Lock', page: PrivacyPage()),
                ],
              ),
              const SettingsSection(
                title: 'App Settings',
                tiles: [
                  SettingsTile(title: 'Language', page: AppSettingsPage()),
                  SettingsTile(title: 'Theme', page: AppSettingsPage()),
                  SettingsTile(
                      title: 'Units of Measurement', page: AppSettingsPage()),
                ],
              ),
              
              SettingsSection(
                title: 'Integration & Voice Control',
                tiles: [
                  SettingsTile(
                      title: 'Voice Assistants', page: NotificationsPage()),
                  SettingsTile(
                      title: 'Third-Party Integrations',
                      page: NotificationsPage()),
                ],
              ),
              SettingsSection(
                title: 'Support',
                tiles: [
                  SettingsTile(title: 'FAQs', page: NotificationsPage()),
                  SettingsTile(
                      title: 'Troubleshooting', page: NotificationsPage()),
                  SettingsTile(
                      title: 'Contact Support', page: NotificationsPage()),
                ],
              ),
              SettingsSection(
                title: 'About',
                tiles: [
                  SettingsTile(title: 'App Version', page: NotificationsPage()),
                  SettingsTile(
                      title: 'Terms of Service', page: NotificationsPage()),
                  SettingsTile(
                      title: 'Privacy Policy', page: NotificationsPage()),
                ],
              ),
            ]),
            bottomNavigationBar: bottombar()));
  }
}

class SettingsSection extends StatelessWidget {
  final String title;
  final List<SettingsTile> tiles;

  const SettingsSection({super.key, required this.title, required this.tiles});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.grey[300],
          padding: const EdgeInsets.all(10.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),
        ),
        ...tiles,
        const Divider(),
      ],
    );
  }
}

class SettingsTile extends StatelessWidget {
  final String title;
  final Widget page;

  const SettingsTile({super.key, required this.title, required this.page});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Get.to(page);
      },
    );
  }
}
