// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:sample/data/models/category_model.dart';
import 'package:sample/data/models/meal_details_model.dart';
import 'package:sample/data/models/meal_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = "https://www.themealdb.com/api/json/v1/1";

  static Future<List<Category>> fetchCategories() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/categories.php'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> categoriesJson = data['categories'];
        return categoriesJson.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching categories: $e');
      throw Exception('Failed to load categories. Please check your internet connection.');
    }
  }

  static Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/filter.php?c=$categoryName'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['meals'] == null) return [];
        final List<dynamic> mealsJson = data['meals'];
        return mealsJson.map((json) {
          final meal = Meal.fromJson(json);
          return Meal(
            idMeal: meal.idMeal,
            strMeal: meal.strMeal,
            strMealThumb: meal.strMealThumb,
            strCategory: categoryName,
          );
        }).toList();
      } else {
        throw Exception('Failed to load meals: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching meals by category: $e');
      throw Exception('Failed to load meals for this category. Please try again.');
    }
  }

  static Future<List<Meal>> searchMeals(String query) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/search.php?s=$query'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['meals'] == null) return [];
        final List<dynamic> mealsJson = data['meals'];
        return mealsJson.map((json) => Meal.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search meals: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching meals: $e');
      throw Exception('Failed to search meals. Please try again.');
    }
  }

  static Future<MealDetail> fetchMealDetail(String mealId) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/lookup.php?i=$mealId'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['meals'] == null || data['meals'].isEmpty) {
          throw Exception('Meal details not found for ID: $mealId');
        }
        return MealDetail.fromJson(data['meals'][0]);
      } else {
        throw Exception('Failed to load meal details: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching meal detail: $e');
      throw Exception('Failed to load meal details. Please try again.');
    }
  }
}