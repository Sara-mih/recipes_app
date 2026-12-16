import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$_baseUrl/$path'));

    if (response.statusCode != 200) {
      throw Exception('Грешка при вчитување (${response.statusCode})');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Category>> getCategories() async {
    final data = await _get('categories.php');
    final List list = data['categories'] ?? [];
    return list.map((item) => Category.fromJson(item)).toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    final List list = data['meals'] ?? [];
    return list.map((item) => Meal.fromJson(item)).toList();
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    final List list = data['meals'] ?? [];
    return list
        .where((item) => item['strCategory'] == category)
        .map((item) => Meal.fromJson(item))
        .toList();
  }

  Future<MealDetail> getMealDetail(String id) async {
    final data = await _get('lookup.php?i=$id');
    final List list = data['meals'] ?? [];
    if (list.isEmpty) throw Exception('Рецептот не е пронајден');
    return MealDetail.fromJson(list.first);
  }

  Future<MealDetail> getRandomMeal() async {
    final data = await _get('random.php');
    final List list = data['meals'] ?? [];
    if (list.isEmpty) throw Exception('Нема рецепт');
    return MealDetail.fromJson(list.first);
  }
}
