class Product {
  final int id;
  final String name;
  final String subtitle;
  final String description;
  final double price;
  final String category;
  final String brand;
  final String image;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.category,
    required this.brand,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      category: (json['category'] as String?) ?? 'Genel',
      brand: (json['brand'] as String?) ?? 'Diğer',
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'description': description,
      'price': price,
      'category': category,
      'brand': brand,
      'image': image,
    };
  }
}