import 'dart:convert';
import 'dart:ffi';

import 'package:http/http.dart' as http;
import 'package:recept_book/models/meal_recipe.dart';

Future<MealRecipe> fetchMeal(Long id) async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
  );

  if (response.statusCode == 200) {
    return MealRecipe.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  } else {
    throw Exception('Failed to load meal recipe');
  }
}
