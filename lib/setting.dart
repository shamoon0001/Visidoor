import 'package:flutter/material.dart';

void main() {
  runApp(VissyDoorSettingsApp());
}

class VissyDoorSettingsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SettingsPage(),
    );
  }
}

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Vissy Door Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profile Settings'),
            subtitle: Text('Edit your profile information'),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.security),
            title: Text('Security Settings'),
            subtitle: Text('Change password and security options'),
            onTap: () {},
          ),
          Divider(),
          SwitchListTile(
            title: Text('Enable Notifications'),
            secondary: Icon(Icons.notifications),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          Divider(),
          SwitchListTile(
            title: Text('Dark Mode'),
            secondary: Icon(Icons.dark_mode),
            value: _darkMode,
            onChanged: (value) {
              setState(() {
                _darkMode = value;
              });
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.devices),
            title: Text('Device Management'),
            subtitle: Text('Manage connected devices'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
