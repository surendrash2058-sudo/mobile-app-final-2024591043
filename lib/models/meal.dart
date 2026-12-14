class Meal {
<<<<<<< HEAD
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;
  final List<String> measures;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.instructions,
    this.ingredients = const [],
    this.measures = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    List<String> measures = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient =
          json['strIngredient$i']?.toString().trim() ?? '';

      final measure =
          json['strMeasure$i']?.toString().trim() ?? '';

      if (ingredient.isNotEmpty) {
        ingredients.add(ingredient);
        measures.add(measure);
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
      measures: measures,
    );
  }
}
=======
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
>>>>>>> origin/main
