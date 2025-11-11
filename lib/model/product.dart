class Product {

  final int id;
  final String title;
  final double price;
  final String description;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.description
  });

  String get name => title;

  factory Product.formJson(Map<String, dynamic> json>){
    return Product(
      id: json['id'] ?? 0,
      title: json['name']?.toString() ?? "Unknown Product",
      description: json['description'],
      image: json['image']?.toString() ?? "Unknown Image",
      price: json['price']!= null ? (json['price'] as num).toDouble() : 0,
    );
  }
}