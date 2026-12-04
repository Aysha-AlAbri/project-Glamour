class Product {
  final String id; // ✅ أضف الحقل الجديد
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final double rating;

  const Product({
    required this.id, // ✅ أضف id في الكونستركتر
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.rating,
  });

  // ✅ المقارنة باستخدام id
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  // ✅ التحويل إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imagePath': imagePath,
      'rating': rating,
    };
  }

  // ✅ التحويل من JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      imagePath: json['imagePath'],
      rating: json['rating'],
    );
  }
}
