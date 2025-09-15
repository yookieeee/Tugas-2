import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Page"), centerTitle: true),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Nama Aplikasi: My Flutter App",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 12),
            Text(
              "Versi: 1.0.0",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 12),
            Text(
              "Developer: Muhammad Rifqi Syazani",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}