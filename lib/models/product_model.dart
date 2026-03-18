class Product {
  final int? id;
  final String title;
  final String description;
  final double price;
  final String? thumbnail;
  Product({
    this.id,
    required this.title,
    required this.description,
    required this.price,
    this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'] ?? "",
    );
  }
  Map<String, dynamic> toJson() {
    return {"title": title, "description": description, "price": price};
  }
}
