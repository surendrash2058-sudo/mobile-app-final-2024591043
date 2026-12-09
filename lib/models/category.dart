class MealCategory {
  final String id, name, imageUrl, description;
  const MealCategory({required this.id, required this.name, required this.imageUrl, required this.description});
  factory MealCategory.fromJson(Map<String, dynamic> json) => MealCategory(
    id: '${json['idCategory'] ?? ''}', name: '${json['strCategory'] ?? 'Unknown'}',
    imageUrl: '${json['strCategoryThumb'] ?? ''}', description: '${json['strCategoryDescription'] ?? ''}');
}
