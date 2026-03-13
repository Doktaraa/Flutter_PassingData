import 'package:flutter/material.dart';
import 'product_model.dart';
import 'keranjang_page.dart';

void main() {
  runApp(MaterialApp(
    home: MainContainer(),
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Color(0xFFE3F2FD), // Soft Blue sesuai gambar
      primaryColor: Color(0xFF42A5F5),
    ),
  ));
}

class MainContainer extends StatefulWidget {
  @override
  _MainContainerState createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _currentIndex = 0;

  List<Product> cartItems = [];

  final List<Product> products = [
    Product(name: "Laptop Gaming", image: "https://cdn-icons-png.flaticon.com/512/428/428001.png", price: 15000000, quantity: 1),
    Product(name: "Handphone 5G", image: "https://cdn-icons-png.flaticon.com/512/644/644458.png", price: 5000000, quantity: 1),
    Product(name: "Headphone BT", image: "https://cdn-icons-png.flaticon.com/512/27/27130.png", price: 1200000, quantity: 1),
    Product(name: "Charger GaN", image: "https://cdn-icons-png.flaticon.com/512/1000/1000851.png", price: 400000, quantity: 1),
    Product(name: "Komputer PC", image: "https://cdn-icons-png.flaticon.com/512/3067/3067260.png", price: 12000000, quantity: 1),
    Product(name: "Sound Bluetooth", image: "https://cdn-icons-png.flaticon.com/512/3159/3159483.png", price: 850000, quantity: 1),
  ];

  // Fungsi Tambah ke Keranjang
  void addToCart(Product p) {
    setState(() {
      cartItems.add(p);
      _currentIndex = 2; // Pindah ke tab Keranjang secara otomatis
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${p.name} berhasil ditambahkan!"),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color(0xFF42A5F5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      _buildHome(),
      _buildMenuGrid(),
      KeranjangPage(cartItems: cartItems), // Sinkronisasi parameter cartItems
      _buildProfile(),
    ];

    return Scaffold(
      body: _pages[_currentIndex],
      extendBody: true,
      bottomNavigationBar: _buildFloatingNavBar(),
    );
  }

  Widget _buildFloatingNavBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15, offset: Offset(0, 5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_rounded, 0),
          _navItem(Icons.grid_view_rounded, 1),
          _navItem(Icons.shopping_cart_rounded, 2),
          _navItem(Icons.person_rounded, 3),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, int index) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF42A5F5).withOpacity(0.15) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: isSelected ? Color(0xFF42A5F5) : Colors.grey[400], size: 28),
      ),
    );
  }

  // --- HALAMAN HOME DENGAN TOMBOL NAVIGASI KE MENU ---
  Widget _buildHome() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hi, Dwi Okta!", style: TextStyle(fontSize: 16, color: Colors.black54)),
            Text("Selamat Datang!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 25),
            
            // Banner Promo
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF42A5F5), Color(0xFF1E88E5)]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text("Promo Elektronik\nDiskon hingga 50%", 
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            
            SizedBox(height: 30),
            
            // KOTAK NAVIGASI BARU: Klik untuk langsung ke bagian beli/snackbar
            GestureDetector(
              onTap: () => setState(() => _currentIndex = 1),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xFF42A5F5).withOpacity(0.3)),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Color(0xFFE3F2FD), shape: BoxShape.circle),
                      child: Icon(Icons.shopping_bag_outlined, color: Color(0xFF42A5F5)),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Belanja Sekarang", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("Klik untuk melihat katalog & beli produk", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuGrid() {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(25, 20, 25, 10),
            child: Text("Katalog Produk", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 120),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 15, mainAxisSpacing: 15),
              itemCount: products.length,
              itemBuilder: (context, i) {
                return Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white, 
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]
                  ),
                  child: Column(
                    children: [
                      Expanded(child: Image.network(products[i].image)),
                      SizedBox(height: 10),
                      Text(products[i].name, style: TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                      Text("Rp ${products[i].price}", style: TextStyle(color: Color(0xFF42A5F5), fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF42A5F5), 
                            shape: StadiumBorder(),
                            elevation: 0, minimumSize: Size(double.infinity, 35)),
                        onPressed: () => addToCart(products[i]),
                        child: Text("Beli", style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfile() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(radius: 50, backgroundColor: Colors.white, child: Icon(Icons.person, size: 50, color: Color(0xFF42A5F5))),
          SizedBox(height: 15),
          Text("Dwi Okta Ramadani", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text("Politeknik Negeri Jember", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}