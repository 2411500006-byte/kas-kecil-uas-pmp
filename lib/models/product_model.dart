class ProductModel {
  final int id;
  final String title, description, category, thumbnail;
  final double price;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.thumbnail,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> j) => ProductModel(
        id: j['id'],
        title: j['title'] ?? '',
        description: j['description'] ?? '',
        category: j['category'] ?? '',
        thumbnail: j['thumbnail'] ?? '',
        price: (j['price'] as num).toDouble(),
      );
}