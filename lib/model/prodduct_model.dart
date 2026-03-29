class ProductModel {
  final int id;
  final String title;
  final String description;
  final Category category;
  final List<String> images;
  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.images,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: Category.jsonFrom(json['category']),
      images: json['images'].cast<String>(),
    );
  }
}
class Category{
 final String name;
 final String slug;
 
 Category({required this.name, required this.slug});
 
 factory Category.jsonFrom(Map<String,dynamic> json){
   return Category(name: json['name'], slug: json['slug']);
 }
}

