class Meal {
  final String id, name, imageUrl;
  final String? category, area, instructions, youtube;
  final List<String> ingredients;
  const Meal({required this.id, required this.name, required this.imageUrl, this.category, this.area, this.instructions, this.youtube, this.ingredients = const []});
  factory Meal.fromJson(Map<String, dynamic> j) {
    final parts=<String>[];
    for (var i=1;i<=20;i++) { final ingredient=(j['strIngredient$i'] ?? '').toString().trim(); final measure=(j['strMeasure$i'] ?? '').toString().trim(); if (ingredient.isNotEmpty) parts.add(measure.isEmpty ? ingredient : '$measure $ingredient'); }
    return Meal(id:'${j['idMeal'] ?? ''}',name:'${j['strMeal'] ?? 'Untitled'}',imageUrl:'${j['strMealThumb'] ?? ''}',category:j['strCategory']?.toString(),area:j['strArea']?.toString(),instructions:j['strInstructions']?.toString(),youtube:j['strYoutube']?.toString(),ingredients:parts);
  }
  factory Meal.fromSummary(Map<String,dynamic> j) => Meal(id:'${j['idMeal'] ?? ''}',name:'${j['strMeal'] ?? 'Untitled'}',imageUrl:'${j['strMealThumb'] ?? ''}');
}
