import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "University Social Platform",
        ),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(15),
            ),

            child: const Column(
              children: [

                Icon(
                  Icons.school,
                  size: 70,
                  color: Colors.deepPurple,
                ),

                SizedBox(height: 15),

                Text(
                  "Welcome Shahjad Mafid 👋",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Welcome to University Social Platform",
                  textAlign: TextAlign.center,
                ),

              ],
            ),
          ),

          const SizedBox(height: 25),

          Card(
            child: ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Friends"),
              subtitle: const Text("Coming Soon"),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Chats"),
              subtitle: const Text("Coming Soon"),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.post_add),
              title: const Text("Posts"),
              subtitle: const Text("Coming Soon"),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notifications"),
              subtitle: const Text("Coming Soon"),
            ),
          ),
        ],
      ),
    );
  }
}