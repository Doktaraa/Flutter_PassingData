import 'package:flutter/material.dart';
import 'product_model.dart';
import 'metode_bayar_page.dart';

class KeranjangPage extends StatefulWidget {
  final List<Product> cartItems; // Menerima list produk dari main.dart
  KeranjangPage({required this.cartItems});

  @override
  _KeranjangPageState createState() => _KeranjangPageState();
}

class _KeranjangPageState extends State<KeranjangPage> {
  // Fungsi untuk menghitung total harga seluruh isi keranjang
  int get totalHarga {
    return widget.cartItems.fold(0, (total, current) => total + (current.price * current.quantity));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Saya", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: widget.cartItems.isEmpty
          ? _buildEmptyCart()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = widget.cartItems[index];
                      return _buildCartItem(item, index);
                    },
                  ),
                ),
                _buildCheckoutSection(),
              ],
            ),
    );
  }

  // Widget jika keranjang kosong
  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
          SizedBox(height: 10),
          Text("Keranjang kamu masih kosong", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // Widget Card untuk setiap produk di keranjang
  Widget _buildCartItem(Product item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          // Gambar Produk
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(item.image, width: 70, height: 70, fit: BoxFit.contain),
          ),
          SizedBox(width: 15),
          // Detail Produk
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text("Rp ${item.price}", style: TextStyle(color: Color(0xFF42A5F5), fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                // Tombol Plus Minus
                Row(
                  children: [
                    _buildQtyBtn(Icons.remove, () {
                      if (item.quantity > 1) setState(() => item.quantity--);
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text("${item.quantity}", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    _buildQtyBtn(Icons.add, () {
                      setState(() => item.quantity++);
                    }),
                  ],
                ),
              ],
            ),
          ),
          // Tombol Hapus
          IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () {
              setState(() {
                widget.cartItems.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Produk dihapus dari keranjang"), duration: Duration(seconds: 1)),
              );
            },
          ),
        ],
      ),
    );
  }

  // Widget helper tombol kecil + dan -
  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.blue[50],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: Color(0xFF42A5F5)),
      ),
    );
  }

  // Bagian Bawah: Total & Tombol Checkout
  Widget _buildCheckoutSection() {
    return Container(
      padding: EdgeInsets.fromLTRB(25, 20, 25, 110), // Padding bawah tinggi agar tidak tertutup nav bar
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Total Bayar", style: TextStyle(color: Colors.grey)),
              Text("Rp $totalHarga", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF42A5F5),
              padding: EdgeInsets.symmetric(horizontal: 35, vertical: 15),
              shape: StadiumBorder(),
              elevation: 0,
            ),
            onPressed: widget.cartItems.isEmpty ? null : () {
              // Passing Data ke halaman pembayaran
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MetodeBayarPage(totalHarga: totalHarga),
                ),
              );
            },
            child: Text("Checkout", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}