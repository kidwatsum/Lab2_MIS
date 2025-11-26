import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:recept_book/models/category.dart';
import 'package:recept_book/models/meal.dart';
import 'package:recept_book/models/meal_recipe.dart';

Future<List<Category>> fetchCategories() async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List categories = data['categories'];

    return categories.map((c) => Category.fromJson(c)).toList();
  } else {
    throw Exception('Failed to load categories');
  }
}

Future<List<Meal>> fetchMealsByCategory(String category) async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List meals = data['meals'];

    return meals.map((m) => Meal.fromJson(m)).toList();
  } else {
    throw Exception('Failed to load meals');
  }
}

Future<MealRecipe> fetchMealById(String id) async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return MealRecipe.fromJson(data['meals'][0]);
  } else {
    throw Exception('Failed to load meal recipe');
  }
}

Future<MealRecipe> fetchRandomMeal() async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return MealRecipe.fromJson(data['meals'][0]);
  } else {
    throw Exception('Failed to load random meal');
  }
}
