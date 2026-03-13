class Product {
  final String name;
  final int price;
  final String image;
  int quantity; // Harus ada ini agar halaman keranjang tidak error

  Product({
    required this.name, 
    required this.price, 
    required this.image, 
    this.quantity = 1, // Beri nilai default 1
  });
}