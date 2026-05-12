class ProductSpecs {
  final Map<String, String> entries;
  const ProductSpecs({required this.entries});
  factory ProductSpecs.fromJson(Map<String, dynamic> json) {
    final entries = <String, String>{};
    json.forEach((key, value) {
      entries[key] = value.toString();
    });
    return ProductSpecs(entries: entries);
  }
  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from(entries);
  }
}
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String currency;
  final String image;
  final ProductSpecs specs;
  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    required this.specs,
  });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as String? ?? '\$0',
      currency: json['currency'] as String? ?? 'USD',
      image: json['image'] as String? ?? '',
      specs: json['specs'] != null
          ? ProductSpecs.fromJson(json['specs'] as Map<String, dynamic>)
          : const ProductSpecs(entries: {}),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'specs': specs.toJson(),
    };
  }
  double get priceAsDouble {
    final cleaned = price.replaceAll(RegExp(r'[^\d.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }
  String get category {
    final lower = name.toLowerCase();
    if (lower.contains('iphone') || lower.contains('iphone se')) {
      return 'iPhone';
    } else if (lower.contains('macbook') || lower.contains('imac')) {
      return 'Mac';
    } else if (lower.contains('ipad')) {
      return 'iPad';
    } else if (lower.contains('watch')) {
      return 'Watch';
    } else {
      return 'Aksesuar';
    }
  }
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product && runtimeType == other.runtimeType && id == other.id;
  @override
  int get hashCode => id.hashCode;
}
class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
  double get totalPrice => product.priceAsDouble * quantity;
}
