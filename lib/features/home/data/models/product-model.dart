class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price ;
  final String thumbnail;
  ProductModel({
    required this.id,
    required this.description,
    required this.thumbnail,
    required this.price,
    required this.title,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json){
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      thumbnail: json['thumbnail'],
    );
  }
}