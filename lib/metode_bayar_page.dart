import 'package:flutter/material.dart';
import 'pembayaran_berhasil_page.dart';

class MetodeBayarPage extends StatefulWidget {
  final int totalHarga;
  MetodeBayarPage({required this.totalHarga});

  @override
  _MetodeBayarPageState createState() => _MetodeBayarPageState();
}

class _MetodeBayarPageState extends State<MetodeBayarPage> {
  String? selectedFinalPayment; 

  final List<String> banks = ["Mandiri", "BRI", "BCA", "BNI", "BSI"];
  final List<String> wallets = ["Dana", "GoPay", "OVO", "ShopeePay"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE3F2FD),
      appBar: AppBar(
        title: Text("Metode Pembayaran", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          // Expanded + SingleChildScrollView untuk mencegah error overflow
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Pilih Metode Pembayaran", 
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  
                  _buildMainLabel(Icons.account_balance_rounded, "Transfer Bank"),
                  _buildDropdownOption(banks, "Pilih Bank (Mandiri, BCA, dll)"),

                  _buildMainLabel(Icons.account_balance_wallet_rounded, "E-Wallet"),
                  _buildDropdownOption(wallets, "Pilih E-Wallet (Dana, OVO, dll)"),

                  _buildCodOption(),
                ],
              ),
            ),
          ),
          
          // Bagian Total dan Tombol tetap di bawah
          _buildBottomCheckout(),
        ],
      ),
    );
  }

  // Label kategori (Transfer Bank / E-Wallet)
  Widget _buildMainLabel(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[700]),
          SizedBox(width: 10),
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  // Dropdown dengan Radio Button di dalamnya
  Widget _buildDropdownOption(List<String> options, String hint) {
    bool isCategorySelected = options.contains(selectedFinalPayment);

    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
            color: isCategorySelected ? Color(0xFF42A5F5) : Colors.white, 
            width: 2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: isCategorySelected ? selectedFinalPayment : null,
          hint: Text(hint),
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: isCategorySelected ? Color(0xFF42A5F5) : Colors.grey),
          items: options.map((String value) {
            bool isThisSelected = selectedFinalPayment == value;
            return DropdownMenuItem<String>(
              value: value,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(value, style: TextStyle(
                    color: isThisSelected ? Color(0xFF42A5F5) : Colors.black87,
                    fontWeight: isThisSelected ? FontWeight.bold : FontWeight.normal
                  )),
                  Radio<String>(
                    value: value,
                    groupValue: selectedFinalPayment,
                    activeColor: Color(0xFF42A5F5),
                    onChanged: (String? val) {
                      setState(() => selectedFinalPayment = val);
                      Navigator.pop(context); // Tutup dropdown otomatis
                    },
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() => selectedFinalPayment = newValue);
          },
        ),
      ),
    );
  }

  Widget _buildCodOption() {
    bool isCodSelected = selectedFinalPayment == "COD";
    return GestureDetector(
      onTap: () => setState(() => selectedFinalPayment = "COD"),
      child: Container(
        margin: EdgeInsets.only(top: 10),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isCodSelected ? Color(0xFF42A5F5) : Colors.white, width: 2),
        ),
        child: Row(
          children: [
            Icon(Icons.delivery_dining_rounded, color: isCodSelected ? Color(0xFF42A5F5) : Colors.grey),
            SizedBox(width: 15),
            Text("COD (Bayar di Tempat)", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            Spacer(),
            Radio<String>(
              value: "COD",
              groupValue: selectedFinalPayment,
              activeColor: Color(0xFF42A5F5),
              onChanged: (value) => setState(() => selectedFinalPayment = value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomCheckout() {
    return Container(
      padding: EdgeInsets.fromLTRB(25, 20, 25, 30),
      decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Agar container menyesuaikan isi
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total Bayar", style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text("Rp ${widget.totalHarga}", 
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF42A5F5))),
            ],
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF42A5F5),
                padding: EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onPressed: selectedFinalPayment == null ? null : () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => PembayaranBerhasilPage(
                    metodeBayar: selectedFinalPayment!,
                    totalBayar: widget.totalHarga,
                  ),
                ));
              },
              child: Text("Bayar Sekarang", 
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}