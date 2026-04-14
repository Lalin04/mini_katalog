class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final double oldPrice;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final bool isFeatured;
  final List<String> tags;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.oldPrice = 0,
    required this.imageUrl,
    required this.category,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isFeatured = false,
    this.tags = const [],
  });

  // fromJson: JSON verisinden Product nesnesi oluşturma
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: json['oldPrice'] != null
          ? (json['oldPrice'] as num).toDouble()
          : 0,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      rating: json['rating'] != null
          ? (json['rating'] as num).toDouble()
          : 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      isFeatured: json['isFeatured'] as bool? ?? false,
      tags: json['tags'] != null
          ? List<String>.from(json['tags'])
          : [],
    );
  }

  // toJson: Product nesnesinden JSON verisi oluşturma
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'oldPrice': oldPrice,
      'imageUrl': imageUrl,
      'category': category,
      'rating': rating,
      'reviewCount': reviewCount,
      'isFeatured': isFeatured,
      'tags': tags,
    };
  }

  // İndirim yüzdesi hesaplama
  int get discountPercentage {
    if (oldPrice <= 0 || oldPrice <= price) return 0;
    return (((oldPrice - price) / oldPrice) * 100).round();
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price)';
  }
}