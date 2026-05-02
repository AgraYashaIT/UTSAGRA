import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("MPL Ticket"),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: [
          // 🎮 Banner
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [Colors.black, Colors.orange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.sports_esports, size: 60, color: Colors.yellow),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Beli Tiket MPL Sekarang!\nJangan sampai ketinggalan 🔥",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),

          // ⚡ Quick Menu
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                menu(Icons.confirmation_number, "Tiket"),
                menu(Icons.schedule, "Jadwal"),
                menu(Icons.star, "Favorit"),
              ],
            ),
          ),

          SizedBox(height: 20),

          // 🔥 Match Populer
          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "🔥 Match Populer",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          cardMatch("RRQ vs EVOS"),
          cardMatch("ONIC vs BTR"),
        ],
      ),
    );
  }

  Widget menu(IconData icon, String title) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.orange,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(title, style: TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget cardMatch(String match) {
    return Card(
      color: Colors.grey[900],
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Icon(Icons.flash_on, color: Colors.yellow),
        title: Text(match, style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }
}
