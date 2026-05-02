import 'package:flutter/material.dart';

class UserPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Profile"), backgroundColor: Colors.black),
      body: Column(
        children: [
          SizedBox(height: 20),

          // 🧑 Avatar
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.orange,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),

          SizedBox(height: 10),

          Text(
            "AgraYasha Gamer",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 5),

          Text("Rank: Mythic 🏆", style: TextStyle(color: Colors.yellow)),

          SizedBox(height: 20),

          // 🎫 Menu
          menuItem(Icons.confirmation_number, "Tiket Saya"),
          menuItem(Icons.favorite, "Match Favorit"),
          menuItem(Icons.settings, "Pengaturan"),
        ],
      ),
    );
  }

  Widget menuItem(IconData icon, String title) {
    return Card(
      color: Colors.grey[900],
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }
}
