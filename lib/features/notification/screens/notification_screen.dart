import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(
                Icons.notifications,
                color: Colors.deepPurple,
              ),
              title: Text("No Notifications"),
              subtitle: Text(
                "You don't have any notifications yet.",
              ),
            ),
          ),
        ],
      ),
    );
  }
}