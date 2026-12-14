<<<<<<< HEAD

class Category {
  final String id;
  final String name;
  final String image;

  Category({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['idCategory'] ?? '',
      name: json['strCategory'] ?? '',
      image: json['strCategoryThumb'] ?? '',
    );
  }
}
=======
class MealCategory {
  final String id, name, imageUrl, description;
  const MealCategory({required this.id, required this.name, required this.imageUrl, required this.description});
  factory MealCategory.fromJson(Map<String, dynamic> json) => MealCategory(
    id: '${json['idCategory'] ?? ''}', name: '${json['strCategory'] ?? 'Unknown'}',
    imageUrl: '${json['strCategoryThumb'] ?? ''}', description: '${json['strCategoryDescription'] ?? ''}');
}
>>>>>>> origin/main
