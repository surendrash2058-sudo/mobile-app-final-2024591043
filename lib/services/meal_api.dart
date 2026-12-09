import 'dart:convert';
import 'package:http/http.dart' as http;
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
