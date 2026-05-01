class Product {
  final int id;
  final String name;        // Untuk title di API
  final String description; // Gunakan nama lengkap ini
  final String image;       // Untuk image di API

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['title'], // Map dari title API ke name
      description: json['description'],
      image: json['image'],
    );
  }
}