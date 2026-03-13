import 'package:flutter/material.dart';

class HasilPage extends StatelessWidget {
  final String method;
  final int total;

  HasilPage({required this.method, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 100),
            Text("Pembayaran Berhasil!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Metode: $method"),
            Text("Total Bayar: Rp $total"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: Text("Kembali ke Menu"),
            )
          ],
        ),
      ),
    );
  }
}