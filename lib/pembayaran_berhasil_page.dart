import 'package:flutter/material.dart';

class PembayaranBerhasilPage extends StatelessWidget {
  final int totalBayar;
  final String metodeBayar;

  // Menerima data dari halaman sebelumnya (Passing Data)
  PembayaranBerhasilPage({required this.totalBayar, required this.metodeBayar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView( // Memperbaiki Overflow agar bisa di-scroll
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ikon Centang Biru
                Center(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFFE3F2FD),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check_circle, size: 100, color: Color(0xFF42A5F5)),
                  ),
                ),
                SizedBox(height: 30),
                
                // Teks Status
                Text(
                  "Pembayaran Berhasil!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  "Pesananmu sedang diproses oleh sistem.",
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),

                // Kartu Rincian Transaksi (Sesuai Gambar)
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      _buildRowDetail("ID Transaksi", "TRX-001402"),
                      Divider(height: 30),
                      _buildRowDetail("Metode Bayar", metodeBayar),
                      Divider(height: 30),
                      _buildRowDetail("Total Bayar", "Rp $totalBayar"),
                      Divider(height: 30),
                      _buildRowDetail("Status", "Sukses", isStatus: true),
                    ],
                  ),
                ),
                SizedBox(height: 50),

                // Tombol Kembali (Memperbaiki posisi agar tidak overflow)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF42A5F5),
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () {
                      // Kembali ke halaman utama dan menghapus semua tumpukan halaman sebelumnya
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: Text(
                      "Kembali ke Beranda",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget pendukung untuk baris detail
  Widget _buildRowDetail(String title, String value, {bool isStatus = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.grey[700])),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isStatus ? Colors.green : Colors.black,
          ),
        ),
      ],
    );
  }
}