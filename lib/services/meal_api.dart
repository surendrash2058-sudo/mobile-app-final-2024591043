import 'dart:convert';
import 'package:http/http.dart' as http;
<<<<<<< HEAD

import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  final http.Client _client;

  MealService({http.Client? client})
      : _client = client ?? http.Client();

  // Get all categories
  Future<List<Category>> getCategories() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['categories'] as List)
          .map((item) => Category.fromJson(item))
          .toList();
    }

    throw Exception('Failed to load categories');
  }

  // Get meals by category
  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/filter.php?c=$category'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List? ?? [])
          .map((item) => Meal.fromJson(item))
          .toList();
    }

    throw Exception('Failed to load meals');
  }

  // Search meals
  Future<List<Meal>> searchMeals(String query) async {
    final response = await _client.get(
      Uri.parse(
        '$baseUrl/search.php?s=${Uri.encodeComponent(query)}',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List? ?? [])
          .map((item) => Meal.fromJson(item))
          .toList();
    }

    throw Exception('Failed to search meals');
  }

  // Get meal details
  Future<Meal?> getMealDetails(String id) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        return null;
      }

      return Meal.fromJson(meals[0]);
    }

    throw Exception('Failed to load meal details');
  }
}
=======
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const _base='https://www.themealdb.com/api/json/v1/1';
  final http.Client _client;
  MealApi({http.Client? client}):_client=client ?? http.Client();
  Future<Map<String,dynamic>> _get(String path) async {
    final response=await _client.get(Uri.parse('$_base/$path')).timeout(const Duration(seconds:15));
    if(response.statusCode!=200) throw Exception('API error: HTTP ${response.statusCode}');
    return jsonDecode(response.body) as Map<String,dynamic>;
  }
  Future<List<MealCategory>> getCategories() async { final d=await _get('categories.php'); return (d['categories'] as List? ?? []).map((e)=>MealCategory.fromJson(e as Map<String,dynamic>)).toList(); }
  Future<List<Meal>> getMealsByCategory(String c) async { final d=await _get('filter.php?c=${Uri.encodeQueryComponent(c)}'); return (d['meals'] as List? ?? []).map((e)=>Meal.fromSummary(e as Map<String,dynamic>)).toList(); }
  Future<Meal?> getMealDetails(String id) async { final d=await _get('lookup.php?i=${Uri.encodeQueryComponent(id)}'); final a=d['meals'] as List?; return a==null || a.isEmpty ? null : Meal.fromJson(a.first as Map<String,dynamic>); }
  Future<List<Meal>> searchMeals(String q) async { final d=await _get('search.php?s=${Uri.encodeQueryComponent(q)}'); return (d['meals'] as List? ?? []).map((e)=>Meal.fromJson(e as Map<String,dynamic>)).toList(); }
  Future<Meal?> getRandomMeal() async { final d=await _get('random.php'); final a=d['meals'] as List?; return a==null || a.isEmpty ? null : Meal.fromJson(a.first as Map<String,dynamic>); }
  void dispose()=>_client.close();
}
>>>>>>> origin/main
