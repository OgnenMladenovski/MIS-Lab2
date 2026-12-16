import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal_category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  Future<List<MealCategory>> listCategories() async {
    List<MealCategory> categories = [];
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      for (var item in data['categories']) {
        categories.add(MealCategory.fromJson(item));
      }
    }
    return categories;
  }

  Future<List<Meal>> listMealsByCategory(String category) async {
    List<Meal> meals = [];
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['meals'] != null) {
        for (var item in data['meals']) {
          meals.add(Meal.fromJson(item));
        }
      }
    }
    return meals;
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    List<Meal> meals = [];
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$query'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['meals'] != null) {
        for (var item in data['meals']) {
          if (item['strCategory'] == category) {
            meals.add(Meal.fromJson(item));
          }
        }
      }
    }
    return meals;
  }

  Future<MealDetail?> loadMealDetail(String id) async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MealDetail.fromJson(data['meals'][0]);
    }
    return null;
  }

  Future<MealDetail?> loadRandomRecipeOfTheDay() async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MealDetail.fromJson(data['meals'][0]);
    }
    return null;
  }
}