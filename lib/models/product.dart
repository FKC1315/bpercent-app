class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double marginRate;
  final String imageUrl;
  final String description;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.marginRate,
    required this.imageUrl,
    required this.description,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      marginRate: (json['marginRate'] as num).toDouble(),
      imageUrl: json['imageUrl'],
      description: json['description'],
      stock: json['stock'],
    );
  }
}
