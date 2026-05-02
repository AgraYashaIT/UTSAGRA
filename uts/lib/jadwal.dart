import 'package:flutter/material.dart';
import 'detail_match.dart';

class JadwalPage extends StatelessWidget {
  final List<Map<String, dynamic>> match = [
    {"tim": "RRQ vs EVOS", "harga": 50000, "icon": Icons.flash_on},
    {"tim": "ONIC vs BTR", "harga": 45000, "icon": Icons.star},
    {"tim": "AE vs GEEK", "harga": 40000, "icon": Icons.sports_esports},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Jadwal MPL"), backgroundColor: Colors.black),
      body: ListView.builder(
        itemCount: match.length,
        itemBuilder: (context, i) {
          var data = match[i];

          return Card(
            color: Colors.grey[900],
            child: ListTile(
              leading: Icon(data["icon"], color: Colors.yellow),
              title: Text(data["tim"], style: TextStyle(color: Colors.white)),
              subtitle: Text(
                "Rp ${data["harga"]}",
                style: TextStyle(color: Colors.green),
              ),
              trailing: Icon(Icons.arrow_forward, color: Colors.white),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DetailMatch(nama: data["tim"], harga: data["harga"]),
                  ),
                );
              },
            ),
          );
        },
      ),
      backgroundColor: Colors.black,
    );
  }
}
