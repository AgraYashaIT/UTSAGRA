import 'package:flutter/material.dart';
import 'beli_tiket.dart';

class DetailMatch extends StatelessWidget {
  final String nama;
  final int harga;

  DetailMatch({required this.nama, required this.harga});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Match")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.sports_esports, size: 80, color: Colors.orange),
          SizedBox(height: 10),
          Text(nama, style: TextStyle(fontSize: 20)),
          Text("Harga: Rp $harga"),
          SizedBox(height: 20),
          ElevatedButton.icon(
            icon: Icon(Icons.confirmation_number),
            label: Text("Beli Tiket"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BeliTiket(nama: nama)),
              );
            },
          ),
        ],
      ),
    );
  }
}
