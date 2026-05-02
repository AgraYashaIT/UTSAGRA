import 'package:flutter/material.dart';

class BeliTiket extends StatelessWidget {
  final String nama;

  BeliTiket({required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pembayaran")),
      body: Center(
        child: ElevatedButton.icon(
          icon: Icon(Icons.payment),
          label: Text("Bayar Tiket"),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Berhasil beli tiket $nama 🎉"),
                backgroundColor: Colors.green,
              ),
            );
          },
        ),
      ),
    );
  }
}
