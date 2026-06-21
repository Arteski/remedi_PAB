import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "title": "New Space Article",
        "subtitle":
            "Artikel terbaru berhasil ditambahkan."
      },
      {
        "title": "SpaceX Update",
        "subtitle":
            "Peluncuran roket terbaru diumumkan."
      },
      {
        "title": "NASA News",
        "subtitle":
            "NASA merilis laporan terbaru."
      },
      {
        "title": "Astronomy Discovery",
        "subtitle":
            "Penemuan baru di luar angkasa."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification"),
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(
              Icons.notifications,
              color: Colors.blue,
            ),
            title: Text(
              notifications[index]["title"]!,
            ),
            subtitle: Text(
              notifications[index]["subtitle"]!,
            ),
          );
        },
      ),
    );
  }
}